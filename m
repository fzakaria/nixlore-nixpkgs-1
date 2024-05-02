From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freebsd: Separate package set contents from construction
Date: Thu, 02 May 2024 16:07:00 +0000
Message-ID: <308138.c2090900353@nixpkgs.nixlore.dev>
In-Reply-To: <308138@nixpkgs.nixlore.dev>
References: <308138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308138#issuecomment-2090900353
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR title is now inaccurate, but I'm ready to merge if ofborg blesses us. we now only export `freebsd{13,14,}{Cross,}`, and `freebsd{Cross,}` are configurable to an exact branch with env var or nixpkgs config.
