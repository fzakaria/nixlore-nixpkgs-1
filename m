From: "eeedean" <eeedean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: 0.3.5 -> 0.3.6
Date: Fri, 10 Jan 2025 21:35:28 +0000
Message-ID: <372738.c2584318409@nixpkgs.nixlore.dev>
In-Reply-To: <372738@nixpkgs.nixlore.dev>
References: <372738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372738#issuecomment-2584318409
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like LM Studio did a thing. [DMGs may be HFS or APFS and undmg only supports HFS](https://discourse.nixos.org/t/help-with-error-only-hfs-file-systems-are-supported-on-ventura/25873). 

I'm trying to provide a fix.
