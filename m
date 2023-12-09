From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: fix unexpected nixpkgs data scheme breakage
Date: Sat, 09 Dec 2023 15:20:07 +0000
Message-ID: <272199.c1848437955@nixpkgs.nixlore.dev>
In-Reply-To: <272199@nixpkgs.nixlore.dev>
References: <272199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272199#issuecomment-1848437955
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ncfavier As you defined to what extent the fields are optional (https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix#L7), could you clarify the intended usage of the maintainer fields? @RaitoBezarius basically asks me to stop doing PRs, even though I usually get rather positive feedback regarding my contributions. This seems to be rooted in the maintainer record data scheme. Personally, I saw the status quo as being very reasonable as it leaves maintainers with a high level of control over their personal data, which seems to be important if we want to leave the door open to contributors from different jurisdictions.
