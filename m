From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3Packages.simplekv: Improperly adds pytestCheckHook to dependencies
Date: Sun, 09 Mar 2025 09:00:09 +0000
Message-ID: <382050.c2708745520@nixpkgs.nixlore.dev>
In-Reply-To: <382050@nixpkgs.nixlore.dev>
References: <382050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382050#issuecomment-2708745520
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In an ideal world upstream would handle their optional requirements. As `simplekv is not really maintained or under active development one would best make a PR with the changes in the upstream repo and we pull that patch.

I added `dulwich` because that was what my consumer of `simplekv` needed as far as I remember.
