From: "cu1ch3n" <cu1ch3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add railsy at 0.1.1
Date: Fri, 15 Nov 2024 15:22:23 +0000
Message-ID: <356107.c2479141427@nixpkgs.nixlore.dev>
In-Reply-To: <356107@nixpkgs.nixlore.dev>
References: <356107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356107#issuecomment-2479141427
X-GitHub-Login: cu1ch3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @mmkaram! Thanks for the contribution but I would suggest you to read the pkgs/README and search for some similar PR examples to see if something can be learned or borrowed before submitting a PR. It will save our time. As you can see, there are thousands of PRs not reviewed.

- You should NOT add include multiple random changes in one commit. You cannot have a commit saying "maintainers: add mmkaram" but you put everything unrelated there.
- You should NOT use random commit message like "Add railsy at 0.1.1"
- You should make sure that the package can be built at least on your machine
- This project by yourself is still too immature and should not be merged into nixpkgs. I would suggest you submit it to NUR https://github.com/nix-community/NUR.
