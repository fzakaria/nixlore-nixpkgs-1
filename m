From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] realvnc-vnc-viewer: replace fetchurl by requireFile to fix captcha
Date: Wed, 17 Apr 2024 08:54:17 +0000
Message-ID: <304058.r2005434446@nixpkgs.nixlore.dev>
In-Reply-To: <304058@nixpkgs.nixlore.dev>
References: <304058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304058#pullrequestreview-2005434446
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

please set `meta.hydraPlatforms = [ ];`  to prevent builds on hydra
