From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.05] openmesh: init at 11.0.0
Date: Mon, 05 Aug 2024 14:14:19 +0000
Message-ID: <332435.c2269184867@nixpkgs.nixlore.dev>
In-Reply-To: <332435@nixpkgs.nixlore.dev>
References: <332435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332435#issuecomment-2269184867
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marcusramberg yes, I think you are right. The commit efb8281 added it, but it belongs to another PR, which was not backported. I’m not sure if I should resubmit this commit. If so, should I switch to the branch `backport-321893-to-release-24.05` and cherry-pick `efb8281`, or can I simply remove myself as a maintainer?

**Update**: It looks like I don't have the necessary access rights. @NixOS/nixpkgs-committers, could I ask for your assistance?
