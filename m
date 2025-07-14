From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/87] haskellPackages: stackage LTS 23.24 -> LTS 23.27
Date: Mon, 14 Jul 2025 08:52:47 +0000
Message-ID: <424162.c3068487814@nixpkgs.nixlore.dev>
In-Reply-To: <424162@nixpkgs.nixlore.dev>
References: <424162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424162#issuecomment-3068487814
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

agda packages tend to be specific to one version of agda, so any update to agda usually breaks all of them. Previous discussions suggested that there was no reasonable way to decouple updating Agda from the rest of the haskell updates (so that we could sync version bumps), and that we should just try to update agda packages asap after the haskell update branch lands.
