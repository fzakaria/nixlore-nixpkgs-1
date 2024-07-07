From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nexusmods-app: use `enableUnfree` in name + description
Date: Sun, 07 Jul 2024 21:31:46 +0000
Message-ID: <321405.c2212583052@nixpkgs.nixlore.dev>
In-Reply-To: <321405@nixpkgs.nixlore.dev>
References: <321405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321405#issuecomment-2212583052
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get the following error:

Thanks for reviewing! There shouldn't be any functional changes to the package (or its tests) in this PR, other than a slight refactor to use `mapAttrs`.

I suspect the issue may already be in nixpkgs? If so, hopefully the update PR will resolve: #318647

Otherwise is there anything I should be checking on my end? (Happy to chat on matrix if easier)
