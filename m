From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI for commit title guidelines adherence
Date: Wed, 17 Jan 2024 18:51:08 +0000
Message-ID: <281573.c1896440948@nixpkgs.nixlore.dev>
In-Reply-To: <281573@nixpkgs.nixlore.dev>
References: <281573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281573#issuecomment-1896440948
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before dismissing an idea, we can take a minute. I don't think that Ofborg will be rewritten tomorrow. As long as we have those conventions in place, and if Atemu is motivated to implement those checks, then why not.

My only concern is if it adds too much friction to the contribution process. I would probably start with a subset of those checks and see if it's viable. Maybe add the other ones as warnings.

A good start could be a simple script in the maintainers/scripts folder that does those checks.
