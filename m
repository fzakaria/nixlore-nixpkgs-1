From: "prinzdezibel" <prinzdezibel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cloudinit: Enable cross compiling for cloudinit
Date: Mon, 16 Dec 2024 10:58:02 +0000
Message-ID: <364509.c2545280521@nixpkgs.nixlore.dev>
In-Reply-To: <364509@nixpkgs.nixlore.dev>
References: <364509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364509#issuecomment-2545280521
X-GitHub-Login: prinzdezibel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@misuzu 
> I've dropped maturin changes since they need another approach and not really needed to fix cloud-init.
I've also added Co-authored-by where I've reused your changes.

To me it looks like the changes are indeed needed to fix cloud-init. I'm not able to cross compile cloud-init from master. The build fails during execution of maturin build hooks.

I've streamlined my changes to be aligned with the PR you mentioned (https://github.com/NixOS/nixpkgs/pull/279145).

Please find my new PR [here](https://github.com/NixOS/nixpkgs/pull/365571).
Thanks.
