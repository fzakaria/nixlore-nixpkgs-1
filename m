From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-24.05] geos: disable failing test in geos_3_11
Date: Mon, 03 Jun 2024 14:06:42 +0000
Message-ID: <316915.c2145296305@nixpkgs.nixlore.dev>
In-Reply-To: <316915@nixpkgs.nixlore.dev>
References: <316915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316915#issuecomment-2145296305
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [discussion on Matrix](https://matrix.to/#/!yNLbWuxtZEZoUZYwKG:nixos.org/$okrc68MGNwa9gnLlWewquGuDUiBKWmaGNzUb9vAjEFY?via=nixos.org&via=matrix.org&via=kidanger.net) a backport to `release-24.05` (which we have with #316916) is sufficient, and no backport to `staging-24.05` is needed.
