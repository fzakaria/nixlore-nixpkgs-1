From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.19.2 -> 4.19.3
Date: Thu, 14 Dec 2023 20:48:21 +0000
Message-ID: <270419.c1856566459@nixpkgs.nixlore.dev>
In-Reply-To: <270419@nixpkgs.nixlore.dev>
References: <270419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270419#issuecomment-1856566459
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A warning that is displayed when building the NixOS config if:
*  `stateVersion`  is <= 23.11
* an additional option has not been enabled on the service to disable the warning
* `pkgs.samba.wafConfigureFlags` does not contain `--without-ad-dc`
?

It should cover most cases while not being too noisy for the majority of users.
