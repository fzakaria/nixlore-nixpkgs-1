From: "DaniD3v" <DaniD3v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sddm-astronaut: 1.0 -> 1.0-unstable-2025-01-05
Date: Tue, 14 Jan 2025 06:43:22 +0000
Message-ID: <372568.c2589150765@nixpkgs.nixlore.dev>
In-Reply-To: <372568@nixpkgs.nixlore.dev>
References: <372568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372568#issuecomment-2589150765
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for the update.
I totally missed the new themes.

Do you think we could use `pkgs.makeDesktopItem` instead? I dont really like the sed workaround.

We can use `builtins.fromTOML` to convert the existing desktop file into a nix expression and then override the `ConfigFile` field, leaving everything else as-is.

If that does not end up working out please add a comment explaining what the sed command does.
