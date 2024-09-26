From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] protonvpn-gui: 4.4.4 -> 4.6.0
Date: Thu, 26 Sep 2024 20:51:21 +0000
Message-ID: <343204.c2377913997@nixpkgs.nixlore.dev>
In-Reply-To: <343204@nixpkgs.nixlore.dev>
References: <343204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343204#issuecomment-2377913997
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now I've created revert PRs for the dependencies bumps that are breaking ProtonVPN version 4.4.
Those 2 version bumps will be added as commits to this PR and to have them merged only when we can confirm that there isn't any functionality regression.

Until those are merged and this PR is completely functional, I've also marked it as draft to make sure that this isn't merged by mistake.
