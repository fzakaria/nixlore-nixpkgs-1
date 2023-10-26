From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: commit header convention for documentation changes
Date: Thu, 26 Oct 2023 13:13:40 +0000
Message-ID: <263059.c1781099930@nixpkgs.nixlore.dev>
In-Reply-To: <263059@nixpkgs.nixlore.dev>
References: <263059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263059#issuecomment-1781099930
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rationale for this change is to reassure newer contributors that the process for docs contributions is roughly the same as any other contribution. There's quite an extensive guide on making (and reviewing) code contributions, but compared to the amount of information on making docs contributions, one wonders whether the process is similar at all. I only proceeded with making a PR for docs changes because I was encouraged by other members of the community.

Having a header for docs changes listed in the convention would've helped reassure me that yes, I can go ahead and make a PR. These details matter.

After I made my PR, I learned that sometimes it may be useful to ping the documentation team on a PR as well to help with feedback, so I'm leaning towards:
- adding info on the commit header to `doc/README.md`,
- adding info on pinging the documentation team if their feedback is needed during the review of a PR,
- and adding a small section `Contributing to documentation` in `CONTRIBUTING.md` pointing to `doc/README.md`.

What do you folks think?
