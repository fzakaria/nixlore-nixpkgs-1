From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: fix longstanding bug in lua envHook causing relative module imports to stop working
Date: Thu, 29 Feb 2024 02:20:21 +0000
Message-ID: <289135.c1970277685@nixpkgs.nixlore.dev>
In-Reply-To: <289135@nixpkgs.nixlore.dev>
References: <289135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289135#issuecomment-1970277685
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fyi, I believe the `pkgs/by-name` check failed due to the base branch change, something relating to https://github.com/NixOS/nixpkgs/pull/282707 or so (not 100% sure). Shouldn't occur again in the future, but please ping me if you see the check failing. It generally shouldn't be ignored, I'm continuously improving it.
