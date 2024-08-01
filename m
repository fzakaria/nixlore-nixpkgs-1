From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] harvid: 0.9.0 -> 0.9.1; tidy up
Date: Thu, 01 Aug 2024 22:13:48 +0000
Message-ID: <331558.r2214113413@nixpkgs.nixlore.dev>
In-Reply-To: <331558@nixpkgs.nixlore.dev>
References: <331558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331558#pullrequestreview-2214113413
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks @emilazy :pray:

I checked linux :heavy_check_mark: then and also checked apple darwin with:
```console
NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix shell --impure github:emilazy/nixpkgs/push-xlsnptznlrsl#harvid
```

and it seems to work nicely too!

```
> harvid --help                                                                                                                                                                         ~
harvid - http ardour video server

Usage: harvid [OPTION] [document-root]
# ...
```


```console
> nix-info -m                                                                                                                                                                           ~
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.5.0, macOS 13.4.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
 ```

Will leave it up to you on whether or not to add the system though :+1:

Reviewed-by: mitchmindtree <mitchmindtree@users.noreply.github.com>
