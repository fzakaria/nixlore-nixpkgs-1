From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video2x: init at 6.4.0
Date: Sun, 02 Mar 2025 19:57:00 +0000
Message-ID: <385636.c2692880296@nixpkgs.nixlore.dev>
In-Reply-To: <385636@nixpkgs.nixlore.dev>
References: <385636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385636#issuecomment-2692880296
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies if I misread the room @NickCao  @GaetanLepage and thanks for the inputs.

I'm happy with whatever approach works best - initially I've discarded `fetchSubmodules` as after 10 minutes it was still downloading - I admit I do not have the best internet in the world, so it might have inflated the negative perception of the download process on my end.

@NickCao I'm going to try your approach - I'll also check why the other required sub dependencies are that big, I think they're pulling in more stuff :S
