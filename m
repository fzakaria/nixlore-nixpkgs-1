From: "nullie" <nullie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] `adwaita-icon-theme-legacy` should be used instead of `adwaita-icon-theme`
Date: Sat, 28 Mar 2026 12:00:49 +0000
Message-ID: <338008.c4147950280@nixpkgs.nixlore.dev>
In-Reply-To: <338008@nixpkgs.nixlore.dev>
References: <338008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338008#issuecomment-4147950280
X-GitHub-Login: nullie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I see the way it is intended to be used is not to replace `adwaita-icon-theme`, but `adwaita-icon-theme` inherits from it (in the upstream). But Nixpkgs derivation for `adwaita-icon-theme` does not add `adwaita-icon-theme-legacy` to build inputs and patches `index.theme` to remove the -legacy theme reference: https://github.com/NixOS/nixpkgs/blob/1073dad219cb244572b74da2b20c7fe39cb3fa9e/pkgs/by-name/ad/adwaita-icon-theme/package.nix#L45
