From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option request: LACT systemd service
Date: Fri, 07 Jun 2024 06:26:53 +0000
Message-ID: <317544.c2154174797@nixpkgs.nixlore.dev>
In-Reply-To: <317544@nixpkgs.nixlore.dev>
References: <317544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317544#issuecomment-2154174797
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **Project description**
> 
> LACT, added to nixpkgs as of #237380, has no NixOS option to enable its systemd service. LACT's daemon mode is _required_ to run in the background (contrary to what the original issue maker suggested), so this seems like a big oversight. I used the package request template here as it's the closest to the issue at hand.

I agree. it's confusing. For now I added a section to the [amd gpu wiki](https://wiki.nixos.org/wiki/AMD_GPU#GUI_tools)
