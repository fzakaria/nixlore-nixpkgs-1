From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wannier90: fix broken
Date: Mon, 07 Jul 2025 15:44:48 +0000
Message-ID: <423048.c3045675950@nixpkgs.nixlore.dev>
In-Reply-To: <423048@nixpkgs.nixlore.dev>
References: <423048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423048#issuecomment-3045675950
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With the amount of changes in the mentioned upstream PR, we could alternatively just update to their latest master, though 😄

I agree to update unstable master. However I need to fix postInstall due to missing `libwannier.so`, upstream changed to `libwannier90.so.4`. If I stupidly search and replace `quantum-espresso` does not compile because of unable to find `wannier90`.
