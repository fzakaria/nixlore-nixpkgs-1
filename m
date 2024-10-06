From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lowdown: add flag to disable the Darwin sandbox
Date: Sun, 06 Oct 2024 23:22:14 +0000
Message-ID: <346945.c2395627171@nixpkgs.nixlore.dev>
In-Reply-To: <346945@nixpkgs.nixlore.dev>
References: <346945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346945#issuecomment-2395627171
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched to an override so that users overlaying `lowdown` will have their customizations applied to `lowdown-unsandboxed`, which is probably what most people would want.
