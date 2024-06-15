From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Aria2 module settings
Date: Sat, 15 Jun 2024 11:01:31 +0000
Message-ID: <303429.c2169315474@nixpkgs.nixlore.dev>
In-Reply-To: <303429@nixpkgs.nixlore.dev>
References: <303429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303429#issuecomment-2169315474
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for breaking your config, can you change that to:
> 
> ```
>   services.aria2 = {
>     enable = true;
>     rpcSecretFile = "${pkgs.writeText "aria" "aria2rpc\n"}";
>     settings = { };
>   };
> ```

Thanks! This fixed the issue for me.
