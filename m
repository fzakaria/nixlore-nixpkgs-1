From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitstatus on x86_64-darwin
Date: Mon, 25 Nov 2024 09:09:53 +0000
Message-ID: <358116.c2497348498@nixpkgs.nixlore.dev>
In-Reply-To: <358116@nixpkgs.nixlore.dev>
References: <358116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358116#issuecomment-2497348498
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I introduced that in https://github.com/NixOS/nixpkgs/commit/c455166b5f3e62357fd0c40be2721dd78c36cfca, the same day I reverted it (there was a couple rounds of botched fixes for an issue). Are you confident in that bisect result? It might have been one of the other related changes that broke it.
