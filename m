From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl8852au: init at 70bdde2
Date: Tue, 12 Mar 2024 12:16:17 +0000
Message-ID: <279702.r1930890810@nixpkgs.nixlore.dev>
In-Reply-To: <279702@nixpkgs.nixlore.dev>
References: <279702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279702#pullrequestreview-1930890810
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to add `rtl8821au = callPackage ../os-specific/linux/rtl8821au { };` in `pkgs/top-level/linux-kernels.nix`, otherwise it won't get added (unlike what `by-name` does)
