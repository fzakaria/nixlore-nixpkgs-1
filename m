From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxc: fix postInstall substitutions
Date: Sun, 05 Jan 2025 12:48:27 +0000
Message-ID: <371051.r2530890536@nixpkgs.nixlore.dev>
In-Reply-To: <371051@nixpkgs.nixlore.dev>
References: <371051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371051#pullrequestreview-2530890536
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you explain the behavior you're trying to fix? 

I think you're actually reversing the correct order of operations, and changing fail to warn is obscuring this reversal.
