From: "derpolipp" <derpolipp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-wifi-hotspot: fails to run hostapd
Date: Mon, 27 Jan 2025 13:29:30 +0000
Message-ID: <376608.c2615767610@nixpkgs.nixlore.dev>
In-Reply-To: <376608@nixpkgs.nixlore.dev>
References: <376608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376608#issuecomment-2615767610
X-GitHub-Login: derpolipp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I enabled polkit in my `configuration.nix` (it was off before). Running either the command you posted or simply `wihotspot`  yields the exact same error as before. What further files would it be helpful to provide?
