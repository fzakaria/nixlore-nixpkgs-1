From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alsa: rebirth from the ashes
Date: Tue, 10 Dec 2024 09:32:36 +0000
Message-ID: <337345.c2530999733@nixpkgs.nixlore.dev>
In-Reply-To: <337345@nixpkgs.nixlore.dev>
References: <337345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337345#issuecomment-2530999733
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dermetfan It turns out you did nothing wrong, it's just that on 24.11 ALSA is broken by pipewire being enabled unconditionally. https://github.com/NixOS/nixpkgs/pull/339209
