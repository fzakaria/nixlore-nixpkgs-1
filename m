From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glm: 0.9.9.8 -> 1.0.1, opensplat: 1.1.2 -> 1.1.3, fix frogatto's engine's build
Date: Mon, 13 May 2024 07:58:05 +0000
Message-ID: <308253.c2106897030@nixpkgs.nixlore.dev>
In-Reply-To: <308253@nixpkgs.nixlore.dev>
References: <308253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308253#issuecomment-2106897030
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why ofborg just pinged several people, but I guess I better give a status report
* I'm still investigating one last build failure in tinygo which I'm not sure I'm responsible for
* Scrumplex' patch has fixed the EmptyEpsilon buildfailure (I accidentally ignored it thinking it's some kind of metapackage due to the naming…)
* (Heads up if you're running `nixpkgs-rewiew`: The torch build requires 72 GiB of memory at `"--build-args=--cores 20"`. (And takes 2 hours on my box))
