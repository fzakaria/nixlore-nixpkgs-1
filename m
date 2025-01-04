From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mlterm: unbreak
Date: Sat, 04 Jan 2025 22:41:15 +0000
Message-ID: <370949.c2571430146@nixpkgs.nixlore.dev>
In-Reply-To: <370949@nixpkgs.nixlore.dev>
References: <370949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370949#issuecomment-2571430146
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the UIM patch is a one‐liner, but I assume you need `autoreconfHook` for it to work. If it still doesn’t work with that I can look into it.

For `mlterm`, the warnings can simply be disabled instead. However these are legitimate issues with the code so I would personally prefer bumping to the current Git HEAD over overriding compiler flags that will most likely never get removed even after an update to a version that shouldn’t have those issues.
