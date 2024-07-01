From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_betterbird_115.9_=E2=86=92_115.12?=
Date: Mon, 01 Jul 2024 08:12:49 +0000
Message-ID: <323169.c2199517368@nixpkgs.nixlore.dev>
In-Reply-To: <323169@nixpkgs.nixlore.dev>
References: <323169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323169#issuecomment-2199517368
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can try but I don't understand what file is the hash of line 39 from?

You just delete it (let it be `hash = "";`) and run the build, it will fail with the right hash.

Before submitting PRs you may also read https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md.
