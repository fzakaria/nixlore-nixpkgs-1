From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usrsctp: fix build with clang 15+
Date: Mon, 23 Oct 2023 20:23:01 +0000
Message-ID: <262809.c1775961218@nixpkgs.nixlore.dev>
In-Reply-To: <262809@nixpkgs.nixlore.dev>
References: <262809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262809#issuecomment-1775961218
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the PR with a patch to remove the unused variables and add the missing prototypes. I initially tried applying the commits from upstream FreeBSD that did this, but they didn’t apply cleanly, so I made the changes manually to create the included patch. I also retargeted to staging.
