From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] star: cleanup and enable other Unix platforms
Date: Mon, 30 Jun 2025 04:20:08 +0000
Message-ID: <420855.r2969847750@nixpkgs.nixlore.dev>
In-Reply-To: <420855@nixpkgs.nixlore.dev>
References: <420855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420855#pullrequestreview-2969847750
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

#421164 works for me locally on aarch64-darwin. Since it now works on all the relevant platform-arches, we can potentially complete resolution of https://github.com/NixOS/nixpkgs/issues/420249 in one PR.

If you agree, you can fast-forward merge https://github.com/arcadio/nixpkgs/pull/1 into this branch and I can close #421164 .
The successful build logs for all platforms are linked to from https://github.com/NixOS/nixpkgs/pull/421164#issuecomment-3019152238 , which is run on the same SHA-1 hash from https://github.com/arcadio/nixpkgs/pull/1 (equivalent PR source branch) that will be retained here if you fast-forward.

In additon to the changes below, #421164 ( https://github.com/NixOS/nixpkgs/pull/421164/commits/36662db6cc4044395d7830733ff28bebcf23bee4 ) also adds the passthru version test https://ryantm.github.io/nixpkgs/builders/testers/#tester-testVersion .
