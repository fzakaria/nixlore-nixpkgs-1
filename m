From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate failing PR check (check-by-name)
Date: Tue, 20 Feb 2024 20:17:07 +0000
Message-ID: <289649.c1954986352@nixpkgs.nixlore.dev>
In-Reply-To: <289649@nixpkgs.nixlore.dev>
References: <289649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289649#issuecomment-1954986352
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If failing CI is ignored, I expect the one merging it to have made sure that it won't cause problems, which was not done here.

I'll bite the bait: as long as the mass-renaming has not landed anywhere, violating `by-name` rules does not cause real problems yet. Unlike eval errors, that usually mean cryptic errors for a priori plausible attempts to install something. 

> but by now these are all fixed, and I actively informed all affected PRs of this. 

You are handling the error reports very well and impressively quickly. Sorry if I had given the impression I doubt that part.

However, not many false positives are needed to burn the confidence temporarily. So yeah, people will ignore some of the complaints from CI until the classes of CI check complaints get to be common knowledge. And it is hard to predict which ones.

(I am not sure what is the true situation with the multi-versioned packages, to be honest, but I am kind of waiting for what the mass-migration PR will do with them… because I am not 100% sure everything is settled right now)
