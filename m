From: "f0x52" <f0x52@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Mon, 17 Mar 2025 14:47:38 +0000
Message-ID: <354032.c2729798445@nixpkgs.nixlore.dev>
In-Reply-To: <354032@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#issuecomment-2729798445
X-GitHub-Login: f0x52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, I've been using the patches from this PR for the last month now (with the small fix I reviewed), and it's worked really well on a combination of aarch64 and x86 systems.

Without the relay server / using the old module I could not get netbird to connect peers reliably at all
