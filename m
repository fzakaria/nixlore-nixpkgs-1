From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adwaita-fonts: init at v48.2
Date: Sat, 01 Feb 2025 21:18:15 +0000
Message-ID: <378641.r2588406817@nixpkgs.nixlore.dev>
In-Reply-To: <378641@nixpkgs.nixlore.dev>
References: <378641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378641#pullrequestreview-2588406817
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please move this to `pkgs/by-name`.

Packages in `pkgs/by-name` doesn't need to be added to `all-packages.nix` and it's where new package should be made.
