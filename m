From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] elixir_1_18: init at 1.18.1
Date: Wed, 25 Dec 2024 15:26:23 +0000
Message-ID: <368123.c2561928641@nixpkgs.nixlore.dev>
In-Reply-To: <368123@nixpkgs.nixlore.dev>
References: <368123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368123#issuecomment-2561928641
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The ofborg cherry pick failed, not sure even what that is

It's a check to verify that the cherry-picked commit matches the original commit. I had to modify it though because of the dropping of the deprecated elixir versions.

There's a note in the check log:

> Note this should not necessarily be treated as a hard fail, but a reviewer's attention should be drawn to it and github actions have no way of doing that but to raise a 'failure'
