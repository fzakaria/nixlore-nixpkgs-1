From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rubyPackages.zlib: init at 3.1.1
Date: Fri, 11 Oct 2024 19:07:30 +0000
Message-ID: <345746.c2407981652@nixpkgs.nixlore.dev>
In-Reply-To: <345746@nixpkgs.nixlore.dev>
References: <345746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345746#issuecomment-2407981652
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR. A couple of requests:
1. Please add the new gem to the Gemfile per the [instructions in the manual](https://nixos.org/manual/nixpkgs/stable/#adding-a-gem-to-the-default-gemset). That way if anyone runs the update script, your new package is not automatically removed from the Nix file you edited in this PR. You can probably skip the step of running the update script (or run it just to make sure the changes it makes to the Nix file agree with the changes you've made yourself) because I see there are other differences and updates to the file that the update script creates which you probably do not want your PR to need to address.
2. Can you squash your two commits into one and format the commit message the same way for formatted your PR title (`rubyPackages.zlib: init at 3.1.1`)?
