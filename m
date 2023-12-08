From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serverless: use buildNpmPackage
Date: Fri, 08 Dec 2023 01:13:16 +0000
Message-ID: <271034.c1846350792@nixpkgs.nixlore.dev>
In-Reply-To: <271034@nixpkgs.nixlore.dev>
References: <271034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271034#issuecomment-1846350792
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant that the transition from `nodePackages.serverless` -> `serverless` is not easily grep-able in the commit messages, but i just browsed the git log and saw that this is common convention for transition to buildNpmPackage.
