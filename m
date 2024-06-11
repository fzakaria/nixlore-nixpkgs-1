From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meshtastic CLI client doesn't work: ModuleNotFoundError: No module named 'packaging'
Date: Tue, 11 Jun 2024 06:33:37 +0000
Message-ID: <318938.c2159904152@nixpkgs.nixlore.dev>
In-Reply-To: <318938@nixpkgs.nixlore.dev>
References: <318938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318938#issuecomment-2159904152
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like just adding `packaging` to the dependencies works
