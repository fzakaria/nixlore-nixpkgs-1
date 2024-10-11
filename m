From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix codeowner workflow for branches starting with "pr"
Date: Fri, 11 Oct 2024 01:58:51 +0000
Message-ID: <347831.c2406389722@nixpkgs.nixlore.dev>
In-Reply-To: <347831@nixpkgs.nixlore.dev>
References: <347831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347831#issuecomment-2406389722
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> conflict if the PR branch starts with "pr"

FWIW, starting with "pr/" caused failure.  However, starting with "pr-" is [fine].

[fine]: https://github.com/NixOS/nixpkgs/actions/runs/11284652322/job/31386180466?pr=347826
