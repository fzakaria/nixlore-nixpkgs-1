From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/homepage-dashboard: support structured config
Date: Mon, 04 Mar 2024 21:45:30 +0000
Message-ID: <291554.c1977515743@nixpkgs.nixlore.dev>
In-Reply-To: <291554@nixpkgs.nixlore.dev>
References: <291554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291554#issuecomment-1977515743
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 @adamcstephens okay I had some time this evening to try and get a patch landed upstream. I originally opened a PR, but the project requires a feature request with at leat 10 upvotes (I've added the request [here](https://github.com/gethomepage/homepage/discussions/3067)).

For now, I'm using `fetchpatch` to grab the patch from my branch. This simplifies the logging quite a bit.
