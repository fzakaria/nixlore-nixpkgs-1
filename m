From: "LucasFA" <LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxedo-drivers: 4.11.3 -> 4.12.1
Date: Mon, 03 Feb 2025 22:10:39 +0000
Message-ID: <378627.c2632235900@nixpkgs.nixlore.dev>
In-Reply-To: <378627@nixpkgs.nixlore.dev>
References: <378627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378627#issuecomment-2632235900
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, I didn't check if there were updates. I'll float the idea of adding a `passthru.updateScript = nix-update-script { };` line. See the [wiki article](https://wiki.nixos.org/wiki/Nixpkgs/Update_Scripts) on it, for example.
