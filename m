From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apptainer, singularity: precede system-level bin paths in `defaultPath` and fix `singularity` image running
Date: Thu, 25 Apr 2024 09:13:52 +0000
Message-ID: <306730.rc1579150278@nixpkgs.nixlore.dev>
In-Reply-To: <306730.patch.dbcf7cf697c6@nixpkgs.nixlore.dev>
References: <306730@nixpkgs.nixlore.dev> <306730.patch.dbcf7cf697c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306730#discussion_r1579150278
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -269,6 +269,19 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - `paperless`' `services.paperless.extraConfig` setting has been removed and converted to the free-form type and option named `services.paperless.settings`.
>  
> +- `apptainer` and `singularity` now prioritize `PATH` from the system over those constructed from dependent packages, when it comes to the substitution of `defaultPath` values. It is now constructed by the following sources, ordered by their precedence:

To be honest, at this point I don't have a good idea of what `defaulPath` refers to, I'm not sure an average reader does either
