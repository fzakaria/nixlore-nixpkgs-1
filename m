From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: generalize and refactor setup hooks
Date: Fri, 08 Mar 2024 14:26:48 +0000
Message-ID: <281576.c1985789704@nixpkgs.nixlore.dev>
In-Reply-To: <281576@nixpkgs.nixlore.dev>
References: <281576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281576#issuecomment-1985789704
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries! Thanks for following up on this one. I'll take a look at what's failing ofborg.

> I'm also concerned much stat (and real io, depending on the hooks)

Are you referring to the fact that we generate a lot of file accesses? That is, the comment you wrote in https://github.com/NixOS/nixpkgs/pull/277213#discussion_r1437332922 ? If it is, it was more or less the next thing on my radar to take a look at after this PR :slightly_smiling_face: (well, when I find time)
