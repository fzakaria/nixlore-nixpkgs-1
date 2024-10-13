From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcegit: init at 2025.1
Date: Sun, 13 Oct 2024 17:21:19 +0000
Message-ID: <303865.c2409057614@nixpkgs.nixlore.dev>
In-Reply-To: <303865@nixpkgs.nixlore.dev>
References: <303865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303865#issuecomment-2409057614
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the only thing missing here the formatting of the deps.nix or why does it not continue?
> 
> ```
> Please go to the Nixpkgs root directory, run `nix-shell`, then:
> nixfmt 'pkgs/by-name/so/sourcegit/deps.nix'
> ```



I don't think there was a decision made yet about whether or not we should keep generated files formatted, so this is not a blocker.

I am still waiting for someone to review/merge this PR.
I can send this again into the review requests Matrix channel.
