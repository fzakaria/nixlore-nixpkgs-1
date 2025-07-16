From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-jdk: fix with structured attrs
Date: Wed, 16 Jul 2025 20:31:38 +0000
Message-ID: <425529.c3080416264@nixpkgs.nixlore.dev>
In-Reply-To: <425529@nixpkgs.nixlore.dev>
References: <425529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425529#issuecomment-3080416264
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the font issue is caused by fontconfig missing from the rpath of javac. if you add it to LD_PRELOAD it works. Thanks to the analysis of @limwa that led to https://github.com/NixOS/nixpkgs/pull/425773
