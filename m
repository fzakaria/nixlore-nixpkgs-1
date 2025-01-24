From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: remove linuxPackages.zfs alias
Date: Fri, 24 Jan 2025 22:44:40 +0000
Message-ID: <376115.c2613536497@nixpkgs.nixlore.dev>
In-Reply-To: <376115@nixpkgs.nixlore.dev>
References: <376115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376115#issuecomment-2613536497
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`zfs_unstable` also exists, meaning we will still need the infrastructure for multiple versions. Since upstream supports two releases at a time, I'm fine with doing so as well. 

I don't have a strong opinion either way, but it's pretty simple to support three variations if we already support two. :)
