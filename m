From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copilot-language-server: fix dynamically linked error in copilot-language-server derivation
Date: Fri, 21 Mar 2025 09:12:24 +0000
Message-ID: <391748.c2742763847@nixpkgs.nixlore.dev>
In-Reply-To: <391748@nixpkgs.nixlore.dev>
References: <391748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391748#issuecomment-2742763847
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR!
The content of the PR looks good, but there are a few things to be tweaked:
- If `stdenv` is being needed, maybe the `stdenvNoCC` should be replaced with it
- The formatting is not right (see PR checker complaining how to solve it)
- Commits which are not related to this PR have been pushed
- The commit name should have the format: `copilot-language-server: <name of the fix>`

I am trying to replicate this issue on my machine, but the binary behaves normally, both from nixpkgs and building it myself...
