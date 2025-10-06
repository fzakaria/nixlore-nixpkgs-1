From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plasticscm-{theme,client-{core,gui}}: init at 11.0.16.9791
Date: Mon, 06 Oct 2025 21:35:46 +0000
Message-ID: <416436.r3306973534@nixpkgs.nixlore.dev>
In-Reply-To: <416436@nixpkgs.nixlore.dev>
References: <416436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416436#pullrequestreview-3306973534
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My suggestions may've been a bit vague, so I made a branch with all of my review suggestions realised: https://github.com/dtomvan/nixpkgs/tree/dtomvan/push-kornunpqzvpm

I seem to have broken internationalization there, but it's close enough that you might be able to make something of it with your domain knowledge of this software.

If FHS envs seem like the only way after all, I'd still like to see the restructuring of the packages as I did in my branch, since this is 6 packages where it could've been 3 or so.
