From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon; Releasenotes and (possibly) better error messages for `streamingProcesses`
Date: Mon, 04 Dec 2023 01:08:00 +0000
Message-ID: <270522.rc1413275884@nixpkgs.nixlore.dev>
In-Reply-To: <270522.patch.cbf69c83d3b2@nixpkgs.nixlore.dev>
References: <270522@nixpkgs.nixlore.dev> <270522.patch.cbf69c83d3b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270522#discussion_r1413275884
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

```suggestion
  Please create a PR if you are interested in this feature.
  Due to this, the desired number of such instances {option}`services.mastodon.streamingProcesses` now needs to be declared explicitly.
```
we don't need to squick this onto one line.
