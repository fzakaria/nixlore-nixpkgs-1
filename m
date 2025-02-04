From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapserver: add extraConfig option
Date: Tue, 04 Feb 2025 14:20:32 +0000
Message-ID: <378693.rc1941266705@nixpkgs.nixlore.dev>
In-Reply-To: <378693.patch.ede014e9a7c7@nixpkgs.nixlore.dev>
References: <378693@nixpkgs.nixlore.dev> <378693.patch.ede014e9a7c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378693#discussion_r1941266705
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -421,6 +421,8 @@
>  - The paperless module now has an option for regular automatic export of
>    documents data using the integrated document exporter.
>  
> +- The`services.snapserver`module got an additional option called `extraArgs` allowing users to add a list of strings as cli arguments to the service.

```suggestion
- The `services.snapserver` module now accepts [extraArgs](options.html.#opt-services.snapserver.extraArgs) allowing users to pass additional arguments to the commandline.
```
