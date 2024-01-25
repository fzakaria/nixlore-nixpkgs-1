From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python311Packages.scikit-learn: 1.3.2 -> 1.4.0
Date: Thu, 25 Jan 2024 08:13:17 +0000
Message-ID: <283666.c1909618006@nixpkgs.nixlore.dev>
In-Reply-To: <283666@nixpkgs.nixlore.dev>
References: <283666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283666#issuecomment-1909618006
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also do not understand the full repercussions of this version bump... Maybe some python expert should take a look? :wink: I failed to nixpkgs-review it as the change seems to be too large for my laptop...

**Update:** I went through the changelog and the number of API changes is terrifying. I am okay for this to be closed if we decided that it is too soon for a version bump. One can simply disable the `test_singular_matrix` to fix the build for now.

@ofborg eval
