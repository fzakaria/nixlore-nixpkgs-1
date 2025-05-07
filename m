From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: 2024.3.1.15 -> 2024.3.2.14
Date: Wed, 07 May 2025 00:19:20 +0000
Message-ID: <404791.c2856647411@nixpkgs.nixlore.dev>
In-Reply-To: <404791@nixpkgs.nixlore.dev>
References: <404791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404791#issuecomment-2856647411
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that's probably because the meta location is pointing to the common.nix. I tried changing that specific file last night in the process of testing maintainer pings and got the ping. I think the alternative is setting up a codeowner.

Basically this is occurring since the ping system is file-based, and looks for the definition of maintainers and/or teams for what files to take into account. However, you can also set the location manually.
