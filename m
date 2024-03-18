From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Package project status attribute?
Date: Mon, 18 Mar 2024 04:50:33 +0000
Message-ID: <296646.c2002924200@nixpkgs.nixlore.dev>
In-Reply-To: <296646@nixpkgs.nixlore.dev>
References: <296646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296646#issuecomment-2002924200
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since i have a bit of experience with adding meta attributes, i would name this `abandoned` and make it a boolean set to false by default.

the documentation would say "this package has been officially abandoned by the upstream maintainers"

however, i'm not entirely sure how useful this would be, since you can always just check the repo to see how long it's been since the last commit.

maybe i'll implement this if my other metadata PRs get accepted (otherwise i would have to deal with a fair few merge conflicts)
