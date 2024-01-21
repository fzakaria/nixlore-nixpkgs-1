From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcbor: unstable-2023-01-29 -> 0.10.2
Date: Sun, 21 Jan 2024 04:01:55 +0000
Message-ID: <282467.c1902494110@nixpkgs.nixlore.dev>
In-Reply-To: <282467@nixpkgs.nixlore.dev>
References: <282467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282467#issuecomment-1902494110
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@simonhollingshead greetings !
 
this PR causes mass rebuilds and should target staging
see more https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-causing-mass-rebuilds

there is a commit pitfall when changing target branch, please read 

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging
