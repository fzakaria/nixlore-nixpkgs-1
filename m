From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.root: add Python package for root
Date: Mon, 23 Jun 2025 18:23:14 +0000
Message-ID: <418688.r2951081778@nixpkgs.nixlore.dev>
In-Reply-To: <418688@nixpkgs.nixlore.dev>
References: <418688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418688#pullrequestreview-2951081778
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

let's make the native ROOT dependency overridable and avoid referencing `pkgs` in the `override` interface.
