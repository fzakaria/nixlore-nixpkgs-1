From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: only generate shell completions if possible
Date: Thu, 18 Jul 2024 21:19:57 +0000
Message-ID: <328029.c2237636275@nixpkgs.nixlore.dev>
In-Reply-To: <328029@nixpkgs.nixlore.dev>
References: <328029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328029#issuecomment-2237636275
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like a downgrade if you have binfmt set up and can actually generate said completions, which is why I attempted the fix mentioned in https://github.com/NixOS/nixpkgs/issues/327515#issuecomment-2229814199

@OPNA2608 As I learnt that `emulator`/`emulatorAvailable` trick from you, do you maybe have more insight?
