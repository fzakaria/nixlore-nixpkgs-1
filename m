From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon; Releasenotes and (possibly) better error messages for `streamingProcesses`
Date: Mon, 04 Dec 2023 20:41:46 +0000
Message-ID: <270522.rc1414469118@nixpkgs.nixlore.dev>
In-Reply-To: <270522.rc1413275884@nixpkgs.nixlore.dev>
References: <270522@nixpkgs.nixlore.dev> <270522.rc1413275884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270522#discussion_r1414469118
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -68,10 +68,13 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
> [...]
> +
>  - `services.mastodon` doesn't support providing a TCP port to its `streaming`
>    component anymore, as upstream implemented parallelization by running
>    multiple instances instead of running multiple processes in one instance.
> -  Please create a PR if you are interested in this feature.
> +  Please create a PR if you are interested in this feature.\
> +  Due to this, the desired number of such instances
> +  {option}`services.mastodon.streamingProcesses` now needs to be declared explicitly.

> I just noticed that someone had trimmed the release notes markdown line length, and thus did the same.

Same and I totally disagree with that since then I can't easily read the changelog anymore and it is fine to use more than 1/6 of my screen width.
