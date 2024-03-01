From: "SmolPatches" <SmolPatches@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: epkgs.treesit-grammars can't find native libraries anymore
Date: Fri, 01 Mar 2024 18:59:32 +0000
Message-ID: <292496.c1973756068@nixpkgs.nixlore.dev>
In-Reply-To: <292496@nixpkgs.nixlore.dev>
References: <292496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292496#issuecomment-1973756068
X-GitHub-Login: SmolPatches
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @kurnevsky  I was actually able to stop this from happening by taking these steps
1. I added those ```extraPackages``` as you saw above. 
2. I deleted the emacs/.local directory that doom emacs had been using(previously setup via emacs within distrobox). 
3. I rebuilt doom emacs with doom sync
I am not sure if you are using doom emacs but hopefully this helps.
