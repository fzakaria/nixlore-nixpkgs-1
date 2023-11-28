From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon; Releasenotes and (possibly) better error messages for `streamingProcesses`
Date: Tue, 28 Nov 2023 01:15:49 +0000
Message-ID: <270522.rc1406961346@nixpkgs.nixlore.dev>
In-Reply-To: <270522.patch.cbf69c83d3b2@nixpkgs.nixlore.dev>
References: <270522@nixpkgs.nixlore.dev> <270522.patch.cbf69c83d3b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270522#discussion_r1406961346
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -173,6 +173,7 @@
>  - The latest version of `clonehero` now stores custom content in `~/.clonehero`. See the [migration instructions](https://clonehero.net/2022/11/29/v23-to-v1-migration-instructions.html). Typically, these content files would exist along side the binary, but the previous build used a wrapper script that would store them in `~/.config/unity3d/srylain Inc_/Clone Hero`.
>  
>  - `services.mastodon` doesn't support providing a TCP port to its `streaming` component anymore, as upstream implemented parallelization by running multiple instances instead of running multiple processes in one instance. Please create a PR if you are interested in this feature.
> +  Due to this, the desired number of such instances {option}`services.mastodon.streamingProcesses` now needs to be declared explicitly.

it's probably a bit late for that get into 23.11
