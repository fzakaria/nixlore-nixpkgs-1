From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: emphasize trade-off between versionCheckHook and testers.testVersion
Date: Wed, 25 Sep 2024 16:37:04 +0000
Message-ID: <344321.rc1775574813@nixpkgs.nixlore.dev>
In-Reply-To: <344321.patch.4762d9ba6e8c@nixpkgs.nixlore.dev>
References: <344321@nixpkgs.nixlore.dev> <344321.patch.4762d9ba6e8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344321#discussion_r1775574813
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/versionCheckHook.section.md b/doc/hooks/versionCheckHook.section.md
> @@ -1,6 +1,6 @@
>  # versionCheckHook {#versioncheckhook}
>  
> -This hook adds a `versionCheckPhase` to the [`preInstallCheckHooks`](#ssec-installCheck-phase) that runs the main program of the derivation with a `--help` or `--version` argument, and checks that the `${version}` string is found in that output. You use it like this:
> +This hook adds a `versionCheckPhase` to the [`preInstallCheckHooks`](#ssec-installCheck-phase) that runs the main program of the derivation with a `--help` or `--version` argument, and checks that the `${version}` string is found in that output. If the test fails then the whole build will fail. You use it like this:

That's great :+1:.
