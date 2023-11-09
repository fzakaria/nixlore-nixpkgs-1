From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nodejs_(14|16): drop
Date: Thu, 09 Nov 2023 01:16:24 +0000
Message-ID: <264358.rc1387368612@nixpkgs.nixlore.dev>
In-Reply-To: <264358.patch.7d0e6984c6f8@nixpkgs.nixlore.dev>
References: <264358@nixpkgs.nixlore.dev> <264358.patch.7d0e6984c6f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264358#discussion_r1387368612
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -513,6 +513,10 @@ The module update takes care of the new config syntax and the data itself (user
>  
>  ## Nixpkgs internals {#sec-release-23.11-nixpkgs-internals}
>  
> +- Node.js v14, v16 has been removed as they were end of life. Any dependent packages that contributors were not able to reasonably upgrade were dropped after a month of notice to their maintainers, were **removed**.
> +  - This includes VSCode Server and its open source implementation (openvscode-server).

```suggestion
  - This includes VSCode Server
```
