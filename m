From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] treewide: use finalAttrs.finalPackage in testers.testVersion
Date: Tue, 17 Sep 2024 12:24:43 +0000
Message-ID: <342431.c2355588858@nixpkgs.nixlore.dev>
In-Reply-To: <342431@nixpkgs.nixlore.dev>
References: <342431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342431#issuecomment-2355588858
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`versionCheckHook` turns a sanity/sniff test into a build failure, a tradeoff i believe the package maintainer should get to decide. It is likely to break if a package switches to the 0-unstable-yyyy-mm-dd version schema.
