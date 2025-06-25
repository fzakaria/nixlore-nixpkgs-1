From: "magistau" <magistau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-mono: build from source
Date: Wed, 25 Jun 2025 14:51:39 +0000
Message-ID: <349612.c3005086208@nixpkgs.nixlore.dev>
In-Reply-To: <349612@nixpkgs.nixlore.dev>
References: <349612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349612#issuecomment-3005086208
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering low upstream activity, should I update the PR to use the latest commit? In particular, JetBrains/JetBrainsMono#702, which is quite critical for me, still has zero activity. I've been using it as a locally included patch for quite a while, but it might make sense to provide it on nixpkgs along with other updates. And maybe look into other PRs there that are open without any activity from upstream maintainers.
