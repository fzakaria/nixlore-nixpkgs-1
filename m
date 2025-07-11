From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmud: move to pkgs/by-name
Date: Fri, 11 Jul 2025 23:19:36 +0000
Message-ID: <402169.c3064194175@nixpkgs.nixlore.dev>
In-Reply-To: <402169@nixpkgs.nixlore.dev>
References: <402169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402169#issuecomment-3064194175
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for migrating this package! Please feel free to @ me in the future if there's cleanup to do in packages I'm a maintainer of. It's hard to keep track of nixpkgs :-)

> Would love to see rec -> finalAttrs, repo = name & with lib; being handled too to modernize the package

@Sigmanificient I took a pass at this here: https://github.com/NixOS/nixpkgs/pull/424458 Does that PR match up with what you had in mind?
