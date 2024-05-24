From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS Integration tests: Re-enable for macOS
Date: Fri, 24 May 2024 07:23:14 +0000
Message-ID: <303597.c2128782362@nixpkgs.nixlore.dev>
In-Reply-To: <303597@nixpkgs.nixlore.dev>
References: <303597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303597#issuecomment-2128782362
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is unpleasant for hydra.nixos.org, as there are no darwin machines tagged `apple-virt` (nor `nixos-test`) and not planned soon, so these jobs just rot in the queue and can't be scheduled.

I'm not sure what's the best way around this.  Perhaps add `meta.hydraPlatforms`?
