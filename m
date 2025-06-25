From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.packages.vmware: fix build for 6.15
Date: Wed, 25 Jun 2025 11:50:51 +0000
Message-ID: <411885.c3004488709@nixpkgs.nixlore.dev>
In-Reply-To: <411885@nixpkgs.nixlore.dev>
References: <411885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411885#issuecomment-3004488709
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does this differ from the new changes in https://github.com/philipl/vmware-host-modules/commits/workstation-17.6.3/?

Seems like upstream got updated to work on 6.15. I've removed my patch and bumped the version.
