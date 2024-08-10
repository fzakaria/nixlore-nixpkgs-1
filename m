From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: 1.2.3 -> 1.3.2
Date: Sat, 10 Aug 2024 11:48:30 +0000
Message-ID: <333366.c2281263893@nixpkgs.nixlore.dev>
In-Reply-To: <333366@nixpkgs.nixlore.dev>
References: <333366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333366#issuecomment-2281263893
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the test is broken.

No, ofborg just struggles with these tests. 

I’m also inclined to remove the security flag since the issue was introduced in 1.3.0 so we’ve yet to ship the affected version.
