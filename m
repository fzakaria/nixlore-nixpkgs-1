From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: init module
Date: Wed, 02 Apr 2025 18:45:18 +0000
Message-ID: <392018.c2773413654@nixpkgs.nixlore.dev>
In-Reply-To: <392018@nixpkgs.nixlore.dev>
References: <392018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392018#issuecomment-2773413654
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I still don't understand why we have examples, and support, setting user/group to null and why createDefaultUser is a thing. This seems to be an awkward user interface with odd implications. Why would user/group ever be null?
