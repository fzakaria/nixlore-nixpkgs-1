From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnscrypt-proxy2: add `package` option
Date: Fri, 06 Jun 2025 11:18:23 +0000
Message-ID: <411451.rc2132012877@nixpkgs.nixlore.dev>
In-Reply-To: <411451.patch.101965187eb1@nixpkgs.nixlore.dev>
References: <411451@nixpkgs.nixlore.dev> <411451.patch.101965187eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411451#discussion_r2132012877
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscrypt-proxy2.nix b/nixos/modules/services/networking/dnscrypt-proxy2.nix

Currently, the commit message format is a bit strange to me.

```
nixos/dnscrypt-proxy2: add package option

nixos/dnscrypt-proxy2: remove `with lib;`
```

Maybe this is better:

```
nixos/dnscrypt-proxy2: add package option

Also remove `with lib;`
```

Use a separate commit for `with lib` removal would be even better.
