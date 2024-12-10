From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvs: fixes for implicit function compile errors
Date: Tue, 10 Dec 2024 21:14:53 +0000
Message-ID: <363842.c2532906244@nixpkgs.nixlore.dev>
In-Reply-To: <363842@nixpkgs.nixlore.dev>
References: <363842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363842#issuecomment-2532906244
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried fetching the latest version of the debian patchset and just running `autoreconf` to fix the issue: #364035. ~~There's a build problem on darwin I'll have to look into still though.~~
