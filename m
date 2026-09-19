From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opsdroid: 0.30.0 -> 0.31.0
Date: Sat, 19 Sep 2026 15:11:19 +0000
Message-ID: <559242.rc4053559886@nixpkgs.nixlore.dev>
In-Reply-To: <559242.patch.364e8bcb7f78@nixpkgs.nixlore.dev>
References: <559242@nixpkgs.nixlore.dev> <559242.patch.364e8bcb7f78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559242#discussion_r4053559886
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260919151119.YrOQsjrgSgbU9xioE5zYVuWpdDHHp35wbWZXZYsxdzM@z>

> diff --git a/pkgs/by-name/op/opsdroid/package.nix b/pkgs/by-name/op/opsdroid/package.nix

perhaps
```suggestion
  python312Packages,
}:
let 
  # webexteamssdk is broken on python>=3.13
	python3Packages = python312Packages;
in
```
