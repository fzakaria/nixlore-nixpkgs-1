From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: correct versionCheckHook use
Date: Sun, 26 Jan 2025 16:09:01 +0000
Message-ID: <376275.c2614487469@nixpkgs.nixlore.dev>
In-Reply-To: <376275@nixpkgs.nixlore.dev>
References: <376275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376275#issuecomment-2614487469
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into whether i could set HOME in versionCheckHook or testers.testVersion, but neither allow for adding environ variables. `testers.testVersion` should be trivial to add a `preCheck` or `env` argument to, but `versionCheckHook` is more involved and must go via staging
