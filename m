From: "Soup-64" <Soup-64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: speechd: newest version hardcodes /bin/bash for sd_generic/GenericExecuteSynth
Date: Wed, 21 May 2025 15:47:34 +0000
Message-ID: <409229.c2898443476@nixpkgs.nixlore.dev>
In-Reply-To: <409229@nixpkgs.nixlore.dev>
References: <409229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409229#issuecomment-2898443476
X-GitHub-Login: Soup-64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The hardcoding is introduced by the upstream PR [brailcom/speechd#888](https://github.com/brailcom/speechd/pull/888) and first released with version 0.12.0, but the `speechd` in the `master` branch of Nixpkgs is currently of version 0.11.5. How did you trigger it?

Looking at the PR tracker [here](https://nixpk.gs/pr-tracker.html?pr=375043), and speech-dispatcher logs on my system, it definitely is running 0.12.1

> [Wed May 21 11:19:54 2025 : 520445] speechd:  Initializing output module dummy with binary /nix/store/mdmshqr75cad91dravvkrghfmjjh46kh-speech-dispatcher-0.12.1/libexec/speech-dispatcher-modules/sd_dummy and configuration /home/soup/.config/speech-dispatcher/modules/

Thanks for finding the relevant PR that causes this issue on the speechd end
