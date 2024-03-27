From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: Deprecate vendorSha256 with throw
Date: Wed, 27 Mar 2024 03:08:42 +0000
Message-ID: <299169.rc1540399753@nixpkgs.nixlore.dev>
In-Reply-To: <299169.patch.c9da94beffb6@nixpkgs.nixlore.dev>
References: <299169@nixpkgs.nixlore.dev> <299169.patch.c9da94beffb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299169#discussion_r1540399753
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -179,6 +179,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>    "mysecret"` becomes `services.aria2.rpcSecretFile = "/path/to/secret_file"`
>    where the file `secret_file` contains the string `mysecret`.
>  
> +- `buildGoModule` now throws error when `venhorHash` is not specified. `vendorSha256`, deprecated in Nixpkgs 23.11, is now ignored and is no longer a `vendorHash` alias.

```suggestion
- `buildGoModule` now throws error when `vendorHash` is not specified. `vendorSha256`, deprecated in Nixpkgs 23.11, is now ignored and is no longer a `vendorHash` alias.
```
