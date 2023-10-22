From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/stdenv: rewrite manual build procedure to be closer to an auto-build
Date: Sun, 22 Oct 2023 23:50:55 +0000
Message-ID: <262137.rc1367993515@nixpkgs.nixlore.dev>
In-Reply-To: <262137.patch.8f9e7321f312@nixpkgs.nixlore.dev>
References: <262137@nixpkgs.nixlore.dev> <262137.patch.8f9e7321f312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262137#discussion_r1367993515
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -101,25 +101,62 @@ genericBuild
> [...]
> +Then, run more phases up until the failure is reached.
> +For example, if the failure is in the build phase, the following phases would be required:
> +
> +```bash
> +phases="${preConfigurePhases[*]:-} configurePhase ${preBuildPhases[*]:-} buildPhase" genericBuild
> +```
> +
> +Rerun a single phase as many times as necessary to examine the failure like so:

```suggestion
Re-run a single phase as many times as necessary to examine the failure like so:
```
