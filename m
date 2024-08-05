From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: 13.2.0 -> 13.13.2
Date: Mon, 05 Aug 2024 17:34:14 +0000
Message-ID: <332513.r2219537015@nixpkgs.nixlore.dev>
In-Reply-To: <332513@nixpkgs.nixlore.dev>
References: <332513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332513#pullrequestreview-2219537015
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Good catch. Looks like the update bot hasn't been updating the aarch64 hash [for a while now](https://github.com/NixOS/nixpkgs/pull/258854/files#r1344725850), and that aarch64 support [was added](https://github.com/NixOS/nixpkgs/pull/223607/files) after the update script was made, which broke it.

I'll go ahead and merge this, but long-term we should fix the update script.

Reviewed-by: donovanglover <donovanglover@users.noreply.github.com>
