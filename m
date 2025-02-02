From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: standardize JDKs on darwin
Date: Sun, 02 Feb 2025 02:35:26 +0000
Message-ID: <375212.c2629212103@nixpkgs.nixlore.dev>
In-Reply-To: <375212@nixpkgs.nixlore.dev>
References: <375212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375212#issuecomment-2629212103
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of those 151 reported failing packages on x86_64-darwin, hydra-check only reports the following as successful:
- python312Packages.mapclassify
- python312Packages.mlt
- python312Packages.momepy
- python313Packages.radian
