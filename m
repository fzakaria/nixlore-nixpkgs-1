From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [backport 24.05]: toot: 0.42.0 -> 0.47.0
Date: Wed, 11 Dec 2024 14:21:12 +0000
Message-ID: <359547.c2536136587@nixpkgs.nixlore.dev>
In-Reply-To: <359547@nixpkgs.nixlore.dev>
References: <359547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359547#issuecomment-2536136587
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Aleksanaa what is the policy here? I assume we don't backport to 24.05 then?

No strict policy here. Just ensure that your backported stuff does work and not breaking anything else. You just add term-image commit in this case.
