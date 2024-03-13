From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "sarasa-gothic: 1.0.5 -> 1.0.6"
Date: Wed, 13 Mar 2024 13:17:50 +0000
Message-ID: <295609.c1994387335@nixpkgs.nixlore.dev>
In-Reply-To: <295609@nixpkgs.nixlore.dev>
References: <295609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295609#issuecomment-1994387335
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From upstream:

> IMPORTANT: This is a republish of version 1.0.6 artifacts, due to https://github.com/be5invis/Sarasa-Gothic/issues/369. It turns out that such reports are common among 7z files. As a result, the artifacts are changed to use ZIP format. As a consequence, the TTF package is now breaked down to multiple parts to fit into GitHub's 2GB limit.

I assume the package was working when the PR was created. What about a fix instead of a revert?
