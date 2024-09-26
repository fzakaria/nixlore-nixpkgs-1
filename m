From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/rl-2411: sort incompatibilites by impact
Date: Thu, 26 Sep 2024 15:45:09 +0000
Message-ID: <344677.rc1777347412@nixpkgs.nixlore.dev>
In-Reply-To: <344677.patch.3f56777cf8ef@nixpkgs.nixlore.dev>
References: <344677@nixpkgs.nixlore.dev> <344677.patch.3f56777cf8ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344677#discussion_r1777347412
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -155,6 +155,14 @@
>  
>  ## Backward Incompatibilities {#sec-release-24.11-incompatibilities}
>  
> +- The `sound` options have been removed or renamed, as they had a lot of unintended side effects. See [below](#sec-release-24.11-migration-sound) for details.
> +-

```suggestion

```
