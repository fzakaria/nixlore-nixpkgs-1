From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] makes symlinks for wgpu-native library where odin expects
Date: Mon, 16 Dec 2024 09:19:09 +0000
Message-ID: <365445.r2505596717@nixpkgs.nixlore.dev>
In-Reply-To: <365445@nixpkgs.nixlore.dev>
References: <365445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365445#pullrequestreview-2505596717
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The commits must be restrucutred:

- Make one commit for the change in odin, and a separate one for the change in wgpu-native
- Prefix the commit messages with the package name they affect, for example `odin: add optional wgpu feature` and `wgpu-native: provide build version as env var`
