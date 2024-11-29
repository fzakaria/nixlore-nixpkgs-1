From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.11] Revert "nginx: upgrade pcre to pcre2"
Date: Fri, 29 Nov 2024 18:32:35 +0000
Message-ID: <360184.c2508290040@nixpkgs.nixlore.dev>
In-Reply-To: <360184@nixpkgs.nixlore.dev>
References: <360184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360184#issuecomment-2508290040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am pretty sure my PR fixes the issue as nginx calculates all paths at startup and evaluates the regex's there.
