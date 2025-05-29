From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] printrun: add missing platformdirs dependency
Date: Thu, 29 May 2025 16:49:57 +0000
Message-ID: <411882.r2878956094@nixpkgs.nixlore.dev>
In-Reply-To: <411882@nixpkgs.nixlore.dev>
References: <411882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411882#pullrequestreview-2878956094
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't `setupPyBuildFlags` be dropped?
You should use `substituteInPlace` in `postInstall`.
`meta.changelog` would be nice
