From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jasp-desktop,please
Date: Thu, 02 Nov 2023 09:11:16 +0000
Message-ID: <264279.c1790337792@nixpkgs.nixlore.dev>
In-Reply-To: <264279@nixpkgs.nixlore.dev>
References: <264279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264279#issuecomment-1790337792
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > thank you ，but I had a error when building source：[pastebin.com/HFyBePg8](https://pastebin.com/HFyBePg8)
> 
> Yes, I get the same error. Unfortunately I could not figure out where the file `Engine/jaspBase/R/utility.R` is supposed to come from. That's why the PR is in draft mode (waiting for someone who knows how to fix the build).

    hash = "sha256-h/jFzR5XE+dmETENaBPQ0bCTLJYanpvtJTsMnAwoi9g="; #sha256-h/jFzR5XE+dmETENaBPQ0bCTLJYanpvtJTsMnAwoi9g= sha256-1m0URudMF50pnR7xYuu/d5817ouybaNLTG/h2d1J7rY=
	fetchSubmodules = true;   
After changed above, I got error ：https://pastebin.com/FTGBEu0k
