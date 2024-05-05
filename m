From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-zhooks: init at 0-unstable-10-31-2021
Date: Sun, 05 May 2024 22:15:31 +0000
Message-ID: <296562.c2094970678@nixpkgs.nixlore.dev>
In-Reply-To: <296562@nixpkgs.nixlore.dev>
References: <296562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296562#issuecomment-2094970678
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your commit is breaking [Commit Conventions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions). Please rebase.

In your case reword 215bad7cd9ad6cadff14e2d01fe6aab9827ae6e2 to `zhook: init at 0-unstable-10-31-2021` and squash 883e162c441601905d45bc37a6fd27f32c9c5db6 5cb02ebb8ac4ee6eb5fe37e4998c1b93cd2cb918 into 215bad7cd9ad6cadff14e2d01fe6aab9827ae6e2
