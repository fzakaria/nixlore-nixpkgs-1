From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: fetch brokenPlugins from Wayback Machine
Date: Sat, 01 Mar 2025 22:14:08 +0000
Message-ID: <384668.c2692444424@nixpkgs.nixlore.dev>
In-Reply-To: <384668@nixpkgs.nixlore.dev>
References: <384668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384668#issuecomment-2692444424
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I would suggest we revert this, it seems this file changes quite often, although I'm a bit surprised, shouldn't the hash remain the same for a specific snapshot of the Wayback Machine?
