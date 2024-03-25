From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra_unstable: 2023-12-24 -> 2024-03-08, use nix_2_20
Date: Mon, 25 Mar 2024 19:54:03 +0000
Message-ID: <297392.c2018796056@nixpkgs.nixlore.dev>
In-Reply-To: <297392@nixpkgs.nixlore.dev>
References: <297392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297392#issuecomment-2018796056
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this on my machine sometimes, when builds appear to have failed or are in progress:

```
Mar 25 07:44:09 nixos-asus hydra-server[2549]: [error] Couldn't render template "undef error - DBIx::Class::SQLMaker::ClassicExtensions::puke(): Fatal: NULL-within-IN not implemented: The upcoming SQL::Abstract::Classic 2.0 will emit the logically correct SQL instead of raising this exception. at /nix/store/bm7y731g67mf872ab4mnnsrx9cgn94gj-hydra-unstable-2024-03-08_nix_2_20/libexec/hydra/lib/Hydra/Helper/Nix.pm line 190
```

Not sure what's up with that.
