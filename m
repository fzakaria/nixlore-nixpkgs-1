From: "LucasFA" <LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keylight-cli: init at 1.0.0
Date: Fri, 17 Jan 2025 01:06:49 +0000
Message-ID: <371935.rc1919423913@nixpkgs.nixlore.dev>
In-Reply-To: <371935.patch.f3b1b5902247@nixpkgs.nixlore.dev>
References: <371935@nixpkgs.nixlore.dev> <371935.patch.f3b1b5902247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371935#discussion_r1919423913
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keylight-cli/package.nix b/pkgs/by-name/ke/keylight-cli/package.nix

There's also the `passthru.updateScript = nix-update-script { }`, see the [wiki article on it](https://wiki.nixos.org/wiki/Nixpkgs/Update_Scripts#nix-update_by_Mic92). I can't vouch for it as I haven't yet used it, only requested to use it on a PR of mine :sweat_smile: 

I don't think this is really a requirement, though.
