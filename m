From: "AngryAnt" <AngryAnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [24.11] Merkuro Calendar won't start
Date: Wed, 04 Dec 2024 11:41:33 +0000
Message-ID: <357111.c2517092012@nixpkgs.nixlore.dev>
In-Reply-To: <357111@nixpkgs.nixlore.dev>
References: <357111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357111#issuecomment-2517092012
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For others stumbling on this: An effective workaround is to temporarily add `kdePackages.qtlocation` to _system packages_ - not as an override (which I initially took the stated workaround to mean).

Unless there is a `kdePackages` specific trick to it.
