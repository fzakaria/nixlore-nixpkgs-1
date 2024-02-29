From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] More Python 3.12 enablement (home-assistant edition)
Date: Thu, 29 Feb 2024 02:19:20 +0000
Message-ID: <289893.c1970276930@nixpkgs.nixlore.dev>
In-Reply-To: <289893@nixpkgs.nixlore.dev>
References: <289893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289893#issuecomment-1970276930
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fyi, I believe the `pkgs/by-name` check failed due to the base branch change, probably staging-next didn't have https://github.com/NixOS/nixpkgs/pull/282707 yet or so. Shouldn't occur again in the future. Please ping me if you see the check failing though, it generally shouldn't be ignored, I'm continuously improving it.
