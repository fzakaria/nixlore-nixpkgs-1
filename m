From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apparmor: 4.0.3 -> 4.1.0, rewrite
Date: Tue, 22 Apr 2025 19:54:02 +0000
Message-ID: <400430.c2822335874@nixpkgs.nixlore.dev>
In-Reply-To: <400430@nixpkgs.nixlore.dev>
References: <400430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400430#issuecomment-2822335874
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/apparmor/apparmor/-/issues/513#note_2462939579

So while our parser tests are semi-broken, the VM tests do still pass with musl based parser.  This is most likely less broken than it was before this PR. I am happy with this current state and would just say musl+apparmor users are on their own if they do end up running into edge cases with the parser here.
