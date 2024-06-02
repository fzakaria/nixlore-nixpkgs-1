From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glm: 0.9.9.8 -> 1.0.1, opensplat: 1.1.2 -> 1.1.3, fix frogatto's engine's build
Date: Sun, 02 Jun 2024 06:30:53 +0000
Message-ID: <316573.c2143718860@nixpkgs.nixlore.dev>
In-Reply-To: <316573@nixpkgs.nixlore.dev>
References: <316573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316573#issuecomment-2143718860
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scrumplex Since it seems like no divine input is coming to [this pr](https://github.com/NixOS/nixpkgs/pull/308253#issuecomment-2135266950), I moved it to staging as requested. (I can't set the old PR to draft status again, so I think changing branches there would be a bad idea.)

Is this as you intended? It seems somewhat counterproductive. I can't test anything here because even building opensplat without cuda takes >1000 builds, and ofborg fails with something seemingly unrelated. The previous PR I could at least build, even on my notebook, with `nixpkgs-review pr 308253 '--build-args=--max-jobs 1 --cores 3 -vL'` (sure, it took a day).
