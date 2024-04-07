From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.{torch,torch-bin}: 2.2.1 -> 2.2.2
Date: Sun, 07 Apr 2024 23:19:47 +0000
Message-ID: <299607.c2041641702@nixpkgs.nixlore.dev>
In-Reply-To: <299607@nixpkgs.nixlore.dev>
References: <299607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299607#issuecomment-2041641702
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to make nixpkgs-review check hydra statuses, link latest evaluations, and save the build logs (are still GCed when builds take too long). In their current form nixpkgs-reviews are a waste of energy.

@GaetanLepage says he's re-run the build for `torchWithCuda` manually and it succeeded. The only failing ofborg job reports a timeout. I think the only feasible thing to do is to merge the PR as is. Objections?
