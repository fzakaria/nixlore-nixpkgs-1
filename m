From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/{u,v,w,x,y,z}*: migrate to pyproject = true
Date: Sun, 13 Jul 2025 15:39:32 +0000
Message-ID: <424841.c3067118871@nixpkgs.nixlore.dev>
In-Reply-To: <424841@nixpkgs.nixlore.dev>
References: <424841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424841#issuecomment-3067118871
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may or may not have noticed, but I skipped quite a few packages, so even though we reached the end of the alphabet, there are some packages left.

I mostly skipped packages when I found them too non-trivial to change or knew they were gonna cause many rebuilds.
Or, the thing that happened the most often: the packages that used non python deps in their `propagatedBuildInputs`.
I didn't wanna mess with non-python `propagatedBuildInputs`.
Maybe they are abusing the fact that `PATH` also gets populated from there.
Maybe they actually want it propagated.
Maybe some other third thing I don't know about.
