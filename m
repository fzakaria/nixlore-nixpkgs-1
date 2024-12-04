From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/README.md: relax the requirement of providing option defaults
Date: Wed, 04 Dec 2024 08:30:04 +0000
Message-ID: <334509.rc1868950869@nixpkgs.nixlore.dev>
In-Reply-To: <334509.patch.959155e56a6c@nixpkgs.nixlore.dev>
References: <334509@nixpkgs.nixlore.dev> <334509.patch.959155e56a6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334509#discussion_r1868950869
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/README.md b/nixos/README.md
> @@ -83,6 +83,7 @@ Reviewing process:
>  - Ensure that the introduced options are correct.
>    - Type should be appropriate (string related types differs in their merging capabilities, `loaOf` and `string` types are deprecated).
>    - Description, default and example should be provided.
> +    - Defaults may only be omitted if: (1) the user configuring them is required and (2) they are not used/block evaluation when the the module is not enabled.

```suggestion
    - Defaults may only be omitted if:
      1. the user configuring them is required
      2. they are not used/block evaluation when the the module is not enabled
```

Style suggestion
