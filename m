From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit{,hub}: add tag argument
Date: Thu, 05 Dec 2024 18:09:34 +0000
Message-ID: <355973.c2521087813@nixpkgs.nixlore.dev>
In-Reply-To: <355973@nixpkgs.nixlore.dev>
References: <355973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355973#issuecomment-2521087813
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you could argue that a very long time will go by before most people become actually aware of this if the change has not been applied widely.

And I wouldn't argue against it. It's totally fine if it takes a while; as I said, it's a nice-to-have, not a necessity.

> If I would give it a go, do you think it could be accepted ?

I'd merge that.

Though one issue you'd have to mitigate is that it'd break automatic backports because stable wouldn't have the treewide. We'd either have to do it on stable too (which I'd be apprehensive about) or coordinate this at branch-off.
