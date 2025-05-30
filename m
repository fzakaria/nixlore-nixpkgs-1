From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: backport patches to various CVEs
Date: Fri, 30 May 2025 15:23:15 +0000
Message-ID: <412367.c2922692769@nixpkgs.nixlore.dev>
In-Reply-To: <412367@nixpkgs.nixlore.dev>
References: <412367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412367#issuecomment-2922692769
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Fix signed integer overflow in jvp_array_write and jvp_object_rehash` needed *some* adjustments because its parent was different. And there were some merge conflicts in the test files.
These are not 1:1 the exact same patches, but as close as i could feasibly make them. Tests do still pass.
