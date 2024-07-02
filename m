From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsm-client: update and migrate to by-name and finalAttrs
Date: Tue, 02 Jul 2024 09:13:43 +0000
Message-ID: <320277.c2202456068@nixpkgs.nixlore.dev>
In-Reply-To: <320277@nixpkgs.nixlore.dev>
References: <320277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320277#issuecomment-2202456068
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your PR will be mire likely to be merged if commits are squashed.

Thanks for your hint, but are you sure this would be advantageous?  [CONTRIBUTING.md asks to "Create a commit for each logical unit"](https://github.com/NixOS/nixpkgs/blob/e689d1116660575bac669cbbe1cc05999bbd2f0f/CONTRIBUTING.md#commit-conventions).  There are also [several](https://github.com/NixOS/nixpkgs/pull/309331#pullrequestreview-2064845842) [pull request](https://github.com/NixOS/nixpkgs/pull/300751#discussion_r1623271582) [reviews](https://github.com/NixOS/nixpkgs/pull/269842#pullrequestreview-1748829165) explicitely requesting to split up pull requests into separate commits.  And I concur, as in my experience, splitting pull requests into minimal self-contained commits makes bisecting for errors later much easier.
