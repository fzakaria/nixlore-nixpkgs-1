From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_15.virtualbox
Date: Fri, 30 May 2025 12:10:10 +0000
Message-ID: <412144.c2922222322@nixpkgs.nixlore.dev>
In-Reply-To: <412144@nixpkgs.nixlore.dev>
References: <412144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412144#issuecomment-2922222322
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there no temporary solution?

Overriding the VirtualBox version to 7.2.0_BETA1 works, if you also drop the no_update patch.
