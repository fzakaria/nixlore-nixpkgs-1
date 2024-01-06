From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goldwarden: init at 0.2.7
Date: Sat, 06 Jan 2024 21:43:31 +0000
Message-ID: <278362.c1879837175@nixpkgs.nixlore.dev>
In-Reply-To: <278362@nixpkgs.nixlore.dev>
References: <278362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278362#issuecomment-1879837175
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the required system services should be directly be installed in the package or setup by a NixOS module. The imperative `setup` commands don't fit NixOS very well.
