From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 87.0 -> 91.0
Date: Thu, 03 Apr 2025 16:54:29 +0000
Message-ID: <395529.c2776409610@nixpkgs.nixlore.dev>
In-Reply-To: <395529@nixpkgs.nixlore.dev>
References: <395529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395529#issuecomment-2776409610
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If using pgks/by-name the package entry should be removed from all-packages.nix; you can leave the mkvtoolnix-cli override, though.
