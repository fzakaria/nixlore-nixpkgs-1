From: "jlbribeiro" <jlbribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Tue, 24 Sep 2024 13:03:39 +0000
Message-ID: <324127.c2371215231@nixpkgs.nixlore.dev>
In-Reply-To: <324127@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#issuecomment-2371215231
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the huge popularity of [Immich](https://github.com/immich-app/immich), I'd like to take a bit of time to really thank all the people involved in packaging this.

@jvanbruegge I'd like to thank you for bringing this to the finish line; I know it probably wasn't easy, given this PR was open almost 3 months ago. You started as a [user requesting a package](https://github.com/NixOS/nixpkgs/pull/244803#issuecomment-1988280882) and ended up [stepping up](https://github.com/NixOS/nixpkgs/pull/244803#issuecomment-2201167898) and sharing your work with the rest of the NixOS community, when it looked like the consensus was having [a separate project](https://github.com/NixOS/nixpkgs/pull/244803#issuecomment-1848414921). I'm sure the community will help you maintain both the package and the module up to date, given the frenetic rate at which Immich is being developed :)

There are a couple of unsung heroes I'd like to mention:
- @oddlama, for [taking one of the first stabs at this](https://github.com/NixOS/nixpkgs/pull/244803) more than a year ago!
- @diogotcorreia, for having packaged one of the blockers, [pgvecto.rs](https://github.com/NixOS/nixpkgs/pull/281192)! You also started by sharing your work [in a comment](https://github.com/NixOS/nixpkgs/pull/244803#issuecomment-1858306506), and ended up making it available to the whole nixpkgs and unblocking @oddlama / @jvanbruegge efforts! Thank you!

And a huge thanks to all the reviewers involved!
