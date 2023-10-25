From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: consolidate info on manual linux kernel configs
Date: Wed, 25 Oct 2023 04:14:31 +0000
Message-ID: <263056.c1778478281@nixpkgs.nixlore.dev>
In-Reply-To: <263056@nixpkgs.nixlore.dev>
References: <263056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263056#issuecomment-1778478281
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just went through a lot of issues on the repo looking for more data on use cases, and found:
1. #234084 with a similar use case to mine (kernel used without NixOS)
2. #178476 using the custom kernel in NixOS
3. #216529 also using the custom kernel in NixOS

I still stand by the opinion that the `pkgs.linuxManualConfig` docs should be in Nixpkgs, but perhaps there should be a bit more to document on the NixOS side regarding kernel features and kernel packages specifically with `pkgs.linuxManualConfig`.
