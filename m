From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: Remove use of apple_sdk framework stub paths
Date: Fri, 18 Apr 2025 13:56:22 +0000
Message-ID: <399040.c2815496759@nixpkgs.nixlore.dev>
In-Reply-To: <399040@nixpkgs.nixlore.dev>
References: <399040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399040#issuecomment-2815496759
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How come this is being removed? I remember the odin package requiring these inputs to compile on macos, has there been a recent change so that is not required anymore?

Yes, the Darwin SDK has been fully reworked in #346043. The old-style SDKs were just no-op placeholders now.
