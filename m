From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kanidm_1_3
Date: Mon, 09 Dec 2024 16:24:42 +0000
Message-ID: <363595.c2528559240@nixpkgs.nixlore.dev>
In-Reply-To: <363595@nixpkgs.nixlore.dev>
References: <363595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363595#issuecomment-2528559240
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How much memory do you have? You'll need at least 16GB to build/check kanidm, maybe more.

Also, note that kanidm_1_3 is no longer maintained and you should migrate to kanidm_1_4. Perhaps that's what you're attempting to do, but I want to point it out.
