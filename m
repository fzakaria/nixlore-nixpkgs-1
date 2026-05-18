From: "ImUrX" <ImUrX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] melonloader-installer: init at 4.3.0
Date: Mon, 18 May 2026 23:13:45 +0000
Message-ID: <384656.rc3262720530@nixpkgs.nixlore.dev>
In-Reply-To: <384656.patch.0bf80ef43463@nixpkgs.nixlore.dev>
References: <384656@nixpkgs.nixlore.dev> <384656.patch.0bf80ef43463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384656#discussion_r3262720530
X-GitHub-Login: ImUrX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/melonloader-installer/package.nix b/pkgs/by-name/me/melonloader-installer/package.nix

```suggestion

  strictDeps = true;
  __structuredAttrs = true;

```
seems like there is some new requirements on new packages https://github.com/NixOS/nixpkgs/actions/runs/26065513997/job/76635377112
