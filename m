From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `<name>` as prefix in `types.attrsOf types.submodule` is often unhelpful
Date: Tue, 09 Apr 2024 17:47:08 +0000
Message-ID: <295872.c2045774732@nixpkgs.nixlore.dev>
In-Reply-To: <295872@nixpkgs.nixlore.dev>
References: <295872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295872#issuecomment-2045774732
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pattern that has established itself is to add -`With` variants, in this case `attrsOfWith`, which takes an attribute set with more arguments. In this case it could be

```nix
attrsOfWith {
  elemType = ...;
  metaName = ...;
}
```

I'd be in favor of adding something like this :)
