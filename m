From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresqlPackages.timescaledb: 2.14.2 -> 2.17.2; adopt, nixfmt; postgresqlPackages.timescaledb_toolkit: 1.18.0 -> 1.19.0
Date: Tue, 19 Nov 2024 23:35:55 +0000
Message-ID: <348223.c2486984376@nixpkgs.nixlore.dev>
In-Reply-To: <348223@nixpkgs.nixlore.dev>
References: <348223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348223#issuecomment-2486984376
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kirillrdy you're awesome, thanks! Can I help with this somehow? I could maybe confirm it working on x86_64 with a real world use case. Not sure if I can contribute to the actual PR though.
> 
> Would it be fine to update to the newest version, v2.17.2?
> 
> Any idea if this will make NixOS 24.11?

any testing is much appreciated, I only looked at whats in `nixosTests.timescaledb`

yes I will bump to  v2.17.2

no, this will not make to NixOS 24.11 due to breaking changes, but it doesn't mean it can not be installed on nixos 24.11
