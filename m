From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build Agda with debug printing?
Date: Sat, 06 Jan 2024 16:23:15 +0000
Message-ID: <279147.c1879744540@nixpkgs.nixlore.dev>
In-Reply-To: <279147@nixpkgs.nixlore.dev>
References: <279147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279147#issuecomment-1879744540
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened https://github.com/NixOS/nixpkgs/pull/279188. I am not sure how to add an option to the `Agda` derivation (I think `disableCabalFlag "debug" Agda` should do) and I don't have enough motivation to add an option to the `withPackages` wrapper.
