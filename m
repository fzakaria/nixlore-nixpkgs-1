From: "Scandiravian" <Scandiravian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init grist core at 1.5.1
Date: Sun, 27 Apr 2025 15:15:10 +0000
Message-ID: <376176.c2833506732@nixpkgs.nixlore.dev>
In-Reply-To: <376176@nixpkgs.nixlore.dev>
References: <376176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376176#issuecomment-2833506732
X-GitHub-Login: Scandiravian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To be clear, this is grist core only checking /usr/bin/python3 and /usr/local/bin/python3? Shouldn't this be handled by:
> 
> ```
>           BindReadOnlyPaths = [
>             "${cfg.package.pythonEnv}/bin:/usr/bin"
>             "${cfg.package.pythonEnv}/lib:/usr/lib"
>           ];
> ```
> 
> ?

I think the error might be from `gvisor` and then propagated through grist-core. I'll look into it, when I'm back at the office tomorrow
