From: "Sicheng-Pan" <Sicheng-Pan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kdePackages.wallpaper-engine-plugin: init at 0.5.5-unstable-2024-06-16
Date: Sat, 25 Jan 2025 08:12:12 +0000
Message-ID: <334984.c2613836234@nixpkgs.nixlore.dev>
In-Reply-To: <334984@nixpkgs.nixlore.dev>
References: <334984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334984#issuecomment-2613836234
X-GitHub-Login: Sicheng-Pan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just updated the patch, and it seems to be working for me now. For the `Qt6_DIR` hack, I've observed it in other nix packages (e.g. [here](https://github.com/NixOS/nixpkgs/blob/de4b01424463b762ed5973bd7a5608b79db6958b/pkgs/by-name/pl/plasma-panel-spacer-extended/package.nix#L34)), so I think this might be a not-so-rare workaround for the issue.

@SuperSandro2000 @K900 If you prefer not having such hacks in the repo, please consider closing this until other people can come up with the proper solution
