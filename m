From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drupal: 11.1.7 -> 10.4.8
Date: Sat, 07 Jun 2025 13:51:23 +0000
Message-ID: <414623.rc2133845747@nixpkgs.nixlore.dev>
In-Reply-To: <414623.patch.efd9f22c07d2@nixpkgs.nixlore.dev>
References: <414623@nixpkgs.nixlore.dev> <414623.patch.efd9f22c07d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414623#discussion_r2133845747
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drupal/package.nix b/pkgs/by-name/dr/drupal/package.nix

Can we target the 11.x series tags instead of 10.x? Drupal 10 is scheduled for EOL at the end of this year and Drupal 11 is the version that is recommended for new installs. As @ddogfoodd noticed, the 10.4.8 tag is the most recent tag, but not the most up to date. Right behind it chronologically is 11.4.8, which is the one we should be upgrading to.
