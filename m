From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet: Fix Zsh completions and generate native completions for SDK 10+
Date: Fri, 11 Dec 2026 17:49:46 +0000
Message-ID: <596042.c7629469174@nixpkgs.nixlore.dev>
In-Reply-To: <596042@nixpkgs.nixlore.dev>
References: <596042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596042#issuecomment-7629469174
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@albertbogusz I initially tried cherry picking, but it complains because your account requires signed commits.  I then tried merging, but it complains in CI that 'merging is discouraged'.

Maybe I'll leave the merge in place for now, run the tests, and then commit this PR.
