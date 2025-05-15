From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Feat/build deno package
Date: Thu, 15 May 2025 20:01:45 +0000
Message-ID: <407434.rc2091878492@nixpkgs.nixlore.dev>
In-Reply-To: <407434.patch.32a9eaae701b@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev> <407434.patch.32a9eaae701b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434#discussion_r2091878492
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -871,6 +871,251 @@ stdenv.mkDerivation (finalAttrs: {
>  })
>  ```
>  
> +### buildDenoPackage {#javascript-buildDenoPackage}
> +
> +`buildDenoPackage` allows you to package Deno-based projects in Nixpkgs without the use of an auto-generated dependencies file (as used in [node2nix](#javascript-node2nix)).

```suggestion
`buildDenoPackage` allows you to package [Deno](https://deno.com/) projects in Nixpkgs without the use of an auto-generated dependencies file (as used in [node2nix](#javascript-node2nix)).
```

It would help readers unfamiliar with a particular corner of the IT ecosystem if random-looking strings like project names always had a link to their definition. Especially if they're short, because in that case web search can be completely useless.
