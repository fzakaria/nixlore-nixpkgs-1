From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rPackages.V8
Date: Mon, 09 Sep 2024 08:51:33 +0000
Message-ID: <339861.c2337519534@nixpkgs.nixlore.dev>
In-Reply-To: <339861@nixpkgs.nixlore.dev>
References: <339861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339861#issuecomment-2337519534
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@savyajha https://github.com/NixOS/nixpkgs/pull/337360 has landed on `staging`, not `master`. Can you try to cherry-pick https://github.com/NixOS/nixpkgs/commit/efbf70d52cbd6038d3476fcc2a6358ba5f57d5d9 on top of `master` and re-try to build?
