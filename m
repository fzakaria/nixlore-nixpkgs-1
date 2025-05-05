From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] espanso: adding packages from espanso/hub as plugins
Date: Mon, 05 May 2025 08:01:00 +0000
Message-ID: <403156.c2850207725@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156#issuecomment-2850207725
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the feedback. I have structured the commits as follows:

1. One commit to add myself to the list of maintainers.
2. One commit for initializing `espansoPlugins`.
3. Individual commits for each plugin.

To streamline the process of committing each plugin, I add the `--commit-changes` flag to the update script, which automatically formats and commits each file. However, since `nix fmt` takes a considerable amount of time to run, this resulted in a lengthy process overall. The only manual addition I needed to make was for the licensing information.

If there are any further suggestions or adjustments needed, please let me know.
