From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Tue, 25 Mar 2025 11:44:49 +0000
Message-ID: <370444.r2713325933@nixpkgs.nixlore.dev>
In-Reply-To: <370444@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#pullrequestreview-2713325933
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much for this, I'd love having such a feature upstream and think this would at the very least be good step forward!

I've left a few comments, but feel free to ignore all of them (@Kranzes comment regarding umasks and @4z3 about traps overriding each other as well as the eval error are the only 3 i noticed, that should be blockers IMO).
I know you've got a lot on your plate but hope you'll continue working on this or let us know if not, so someone could pick this up, @Lassulus 

(Personally not too fond of bash as a language for something that entails so much string & path manipulation, but that's the authors choice ;))
