From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerouting: init at 2.1.0
Date: Tue, 22 Apr 2025 09:58:19 +0000
Message-ID: <371943.c2820808421@nixpkgs.nixlore.dev>
In-Reply-To: <371943@nixpkgs.nixlore.dev>
References: <371943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371943#issuecomment-2820808421
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Anyway, as `__darwinAllowLocalNetworking` is already enabled, I'm scared we can't do much more here.
> 
> I guess we could distribute the pre-built jar for darwin and only build on linux?

No, this is not worth it.
Unfortunately, several packages can only build with `sandbox false`. This is why Hydra has it disabled.
