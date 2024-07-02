From: "hacklschorsch" <hacklschorsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [24.05] gitlab-runner: 16.11.1 -> 17.1.0
Date: Tue, 02 Jul 2024 15:01:46 +0000
Message-ID: <321783.c2203465815@nixpkgs.nixlore.dev>
In-Reply-To: <321783@nixpkgs.nixlore.dev>
References: <321783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321783#issuecomment-2203465815
X-GitHub-Login: hacklschorsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OTOH, it seems that GitLab hasn't been upgraded to a new major version - only GitlabRunner has.  IIRC, that doesn't even have a DB?
So maybe downgrading to 16.x is the best route forward?
