From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Aria2 module settings
Date: Fri, 12 Apr 2024 13:24:28 +0000
Message-ID: <303429.rc1562548292@nixpkgs.nixlore.dev>
In-Reply-To: <303429.patch.1389666a117f@nixpkgs.nixlore.dev>
References: <303429@nixpkgs.nixlore.dev> <303429.patch.1389666a117f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303429#discussion_r1562548292
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/aria2.nix b/nixos/tests/aria2.nix
> @@ -0,0 +1,41 @@
> [...]
> +  rpcSecret = "supersecret";
> +  curlBody = {
> +    jsonrpc = 2.0;
> +    id = 1;
> +    method = "aria2.getVersion";
> +    params = [ "token:${rpcSecret}" ];
> +  };
> +in

```suggestion
  rpcListenPort = 6800;
in
```
