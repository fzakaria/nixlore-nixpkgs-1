From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] objfw: move passthru test to its own file
Date: Mon, 23 Dec 2024 18:16:13 +0000
Message-ID: <367625.c2560123217@nixpkgs.nixlore.dev>
In-Reply-To: <367625@nixpkgs.nixlore.dev>
References: <367625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367625#issuecomment-2560123217
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any idea what is being suggested here [#366484 (comment)](https://github.com/NixOS/nixpkgs/pull/366484#discussion_r1895850944) ?

Yes, there is an `objfw-config` tool that can generate compile options (similar to `pkgconfig`). I don't personally use it, so I didn't think of it, but there is a FHS assumption in there I'll need to patch to get it working, then I can use it for the test
