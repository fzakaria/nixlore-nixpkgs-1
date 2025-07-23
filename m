From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kops: add 1.31, 1.32, 1.33, drop 1.27, 1.28, 1.29, 1.30, set default 1.33
Date: Wed, 23 Jul 2025 17:37:13 +0000
Message-ID: <413580.rc2226243374@nixpkgs.nixlore.dev>
In-Reply-To: <413580.patch.1e2cd4132435@nixpkgs.nixlore.dev>
References: <413580@nixpkgs.nixlore.dev> <413580.patch.1e2cd4132435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413580#discussion_r2226243374
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -20,6 +20,12 @@
>  
>  - [SuiteNumérique Docs](https://github.com/suitenumerique/docs), a collaborative note taking, wiki and documentation web platform and alternative to Notion or Outline. Available as [services.lasuite-docs](#opt-services.lasuite-docs.enable).
>  
> +## Breaking Changes {#sec-releaase-25.11-breaking}

Not my wheelhouse, but should we instead include the kOps notice under "Backward Incompatibilities"?
