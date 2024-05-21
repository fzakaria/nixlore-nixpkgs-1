From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: Documentation Updates
Date: Tue, 21 May 2024 02:40:34 +0000
Message-ID: <313252.c2121601107@nixpkgs.nixlore.dev>
In-Reply-To: <313252@nixpkgs.nixlore.dev>
References: <313252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313252#issuecomment-2121601107
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Really appreciate the context provided above, I will think a little deeper on the versioning process as it stands before jumping deeper into that area. 

> The target of this issue should be to move content from Wiki to nixpkgs k3s's README.md, and keep a reference at Wiki for K3s's README.md.
>
> Some things should be a solution instead of a documentation, such as: K3s reset node script. Firewall rules. But that is not required to close this issue. The thinking here is to use Wiki as a user draft for the documentation.

I don't mind owning the first draft on this as I know everyone is busy, looking like I will have some time this coming weekend for work on it. At first blush we could have a primary README that splits out more specific topics where each topic is made as clear and concise as possible. Possibly an examples style directory if we would like more detailed use cases written out (rather than linking to external examples which can link rot). First stab at a possible structure: 

- README.md
- USAGE.md
  - examples/REAL_WORLD_ONE.md
  - examples/REAL_WORLD_TWO.md
- TROUBLESHOOTING.md
- VERSIONING.md
- MAINTENANCE.md

README.md focuses on simple layman's terms descriptions, most basic use case (e.g. single node), and high level descriptions for linking out to the more detailed use cases and reference materials. Keep the cognitive burden of each file low and the purpose clear and constrained.
