From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: yubioath-flutter
Date: Tue, 26 Dec 2023 18:07:43 +0000
Message-ID: <276412.c1869697090@nixpkgs.nixlore.dev>
In-Reply-To: <276412@nixpkgs.nixlore.dev>
References: <276412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276412#issuecomment-1869697090
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried building yubioath-flutter on d2e4e09de4b8a27228295951c3847cfc8f06fd15 (master) and it just pulled from cache

You're using sandbox so I suspect that's not the issue.

nixos-unstable is not directly master, try with master and see if the issue still persists.

Check https://nixpk.gs/pr-tracker.html?pr=276414, nixos-unstable doesn't yet have the fix
