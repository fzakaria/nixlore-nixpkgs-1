From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Aria2 module settings
Date: Sat, 15 Jun 2024 08:43:59 +0000
Message-ID: <303429.c2169215812@nixpkgs.nixlore.dev>
In-Reply-To: <303429@nixpkgs.nixlore.dev>
References: <303429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303429#issuecomment-2169215812
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jys1670 can you please post your `services.aria2` settings in your nixconfig?

Yeah, sure:
```Nix
  services.aria2 = {
    enable = true;
    rpcSecretFile = "${pkgs.writeText "aria" "aria2rpc\n"}";
  };
```
It's working fine if I revert this PR. Should something else be defined for default settings on latest nixos-unstable?
[--show-trace (just in case)](https://pastebin.com/raw/bwGLMJ3j)
