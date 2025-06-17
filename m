From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: 2.3.5 -> 2.3.6, fix tests
Date: Tue, 17 Jun 2025 17:11:21 +0000
Message-ID: <416177.c2981159113@nixpkgs.nixlore.dev>
In-Reply-To: <416177@nixpkgs.nixlore.dev>
References: <416177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416177#issuecomment-2981159113
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That sounds like it'd be a problem upstream too? Or does it run fine upstream?

Yeah, I'd think so too, but like @b-rodrigues just said, they might just be flaky on our end.
I'll do some more testing later to check if that can really be the cause but it'll take some time... (using `dontUseCargoParallelTests=true;` the test suite now takes 15+ minutes to run :smiling_face_with_tear:)

Questions: Could it be because we're not compiling rusty_v8 from source? Could it be because in `x86_64-linux` the sandbox is more strict?
