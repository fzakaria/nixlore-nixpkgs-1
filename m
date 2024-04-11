From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft: treewide: dotnet reorg: dotnet-sdk -> dotnet
Date: Thu, 11 Apr 2024 14:57:12 +0000
Message-ID: <286134.c2049890373@nixpkgs.nixlore.dev>
In-Reply-To: <286134@nixpkgs.nixlore.dev>
References: <286134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286134#issuecomment-2049890373
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to, but there's still at least one problem. The source-built sdk only has packages for the target rid, and we currently do fetch-deps by restoring for all possible rids, so you end up with a bunch of stuff in deps.nix that wouldn't be there with the binary sdk. I should probably make an issue to discuss this and possible solutions.

Given that the source-built distribution *should* be able to cross-build, I believe we should find a way to add to it the packages for other RIDs.
Is it a matter of building it for 4 different RIDs or are these the bootstrap pre-built CentOS packages?
