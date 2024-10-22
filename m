From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-24.05] factorio_2 + factorio-space-age: init at 2.0.8
Date: Tue, 22 Oct 2024 00:51:04 +0000
Message-ID: <350379.c2427996344@nixpkgs.nixlore.dev>
In-Reply-To: <350379@nixpkgs.nixlore.dev>
References: <350379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350379#issuecomment-2427996344
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh! the merge conflicts are because 24.05 never got 1.1.110 and was still on 1.1.107, i.e. these were not backported:

- #324227
- #338300
- #340269 (why were this and the above both merged? :thinking: )

anyway, it's time for me to go to bed for the night, I'll look at this in the morning if it's not already done by someone else instead

for now I renamed the PR to reflect the real version change, but if we want to cherry-pick the full commit sequence properly I can do that tomorrow
