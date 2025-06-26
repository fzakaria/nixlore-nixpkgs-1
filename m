From: "siddharth-narayan" <siddharth-narayan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl_quantum: init at 3.3.2
Date: Thu, 26 Jun 2025 02:13:21 +0000
Message-ID: <364167.c3006804344@nixpkgs.nixlore.dev>
In-Reply-To: <364167@nixpkgs.nixlore.dev>
References: <364167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364167#issuecomment-3006804344
X-GitHub-Login: siddharth-narayan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spacekitteh Thanks for the recommendation! Do you know if there's a way to go the other way from INI -> Nix? Without it, modifying the config seems like it'll be just crudely appending to whatever's already there, or sed replacement. Another option might be to rewrite the entire config in Nix, which I feel is a significantly worse approach.
