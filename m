From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: add script to sweep for unused overrides
Date: Wed, 16 Apr 2025 17:48:10 +0000
Message-ID: <384591.c2810285471@nixpkgs.nixlore.dev>
In-Reply-To: <384591@nixpkgs.nixlore.dev>
References: <384591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384591#issuecomment-2810285471
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel it is good here. Why do you use overrideAttrs for doCheck and patches? We normally also control these via overrideCabal within nixpkgs.
