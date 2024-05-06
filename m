From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: ReadWriteDirectories -> ReadWritePaths
Date: Mon, 06 May 2024 19:31:11 +0000
Message-ID: <309424.c2096758531@nixpkgs.nixlore.dev>
In-Reply-To: <309424@nixpkgs.nixlore.dev>
References: <309424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309424#issuecomment-2096758531
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this need to be added to the changelog?

@techknowlogick I don't think so, because it is an implementation detail of these units. 

As @emilylange confirmed in https://github.com/NixOS/nixpkgs/pull/309424#discussion_r1591383735, it everything still works as expected even if a user overrides a setting to its old name, so this change is only a cleanup to not refer to legacy names should be completely transparent to the users.
