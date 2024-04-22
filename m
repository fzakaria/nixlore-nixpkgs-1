From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mockoon: 6.1.0 -> 8.1.1
Date: Mon, 22 Apr 2024 19:47:03 +0000
Message-ID: <306091.c2070818063@nixpkgs.nixlore.dev>
In-Reply-To: <306091@nixpkgs.nixlore.dev>
References: <306091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306091#issuecomment-2070818063
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason that this isn't building from the `.deb` instead? `.appimage` replicates dependencies, so generally it's better to build from the `.deb`. Also, if it's just going to be a simple version bumping, consider adding `nix-update` so that it auto updates next time? Like in here: https://github.com/NixOS/nixpkgs/pull/300581.
