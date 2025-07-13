From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wannier90: fix broken
Date: Sun, 13 Jul 2025 23:43:37 +0000
Message-ID: <423048.c3067400489@nixpkgs.nixlore.dev>
In-Reply-To: <423048@nixpkgs.nixlore.dev>
References: <423048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423048#issuecomment-3067400489
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like wannier upstream removed/cleaned-up subroutines and variables. Although I still have not compiled quantum-espresso yet, I expect to have quite a big patch in quantum-espresso. Like wannier_setup, wannier_run subroutine got removed (Maybe placed elsewhere I am not so familiar with Fortran, sorry). Also the library name libwannier90.so.4 tells me they are willing to release a new major version otherwise it would have been libwannier90.so.3 right? And the fact that they have not released 4.x yet makes me think that asking quantum-espresso to fix is too much. Or there are other ways to fix I simply do not know.
