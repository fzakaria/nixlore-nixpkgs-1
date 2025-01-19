From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh: tweak for autoupdate
Date: Sun, 19 Jan 2025 00:41:29 +0000
Message-ID: <374209.c2600360383@nixpkgs.nixlore.dev>
In-Reply-To: <374209@nixpkgs.nixlore.dev>
References: <374209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374209#issuecomment-2600360383
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I expect it will work if lib.importJSON ./source.json is removed and use nix-update-script instead of the custom updateScript.

I don't think it will work. Since running `nix-shell maintainers/scripts/update.nix --argstr package mongosh` is working.

You may want see the latest log https://nixpkgs-update-logs.nix-community.org/mongosh/2025-01-14.log.
