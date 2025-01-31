From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtfm: drop
Date: Fri, 31 Jan 2025 10:48:47 +0000
Message-ID: <367995.rc1937037454@nixpkgs.nixlore.dev>
In-Reply-To: <367995.patch.c67ac15eb261@nixpkgs.nixlore.dev>
References: <367995@nixpkgs.nixlore.dev> <367995.patch.c67ac15eb261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367995#discussion_r1937037454
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1147,6 +1147,7 @@ mapAliases {
>    rockbox_utility = rockbox-utility; # Added 2022-03-17
>    rpiboot-unstable = throw "'rpiboot-unstable' has been renamed to/replaced by 'rpiboot'"; # Converted to throw 2024-10-17
>    rr-unstable = rr; # Added 2022-09-17
> +  rtfm = throw "'rtfm' has been replaced by 'biblioteca'"; # Added 2024-12-27

```suggestion
  rtfm = throw "'rtfm' has been removed due to lack of maintainer resources"; # Added 2025-01-31
```
Avoid suggesting `biblioteca` as a replacement since it's missing key features found in `rtfm`, which is actively maintained upstream.
