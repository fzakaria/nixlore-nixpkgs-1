From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add noCentralLog option
Date: Fri, 01 Mar 2024 00:50:19 +0000
Message-ID: <291548.c1972242149@nixpkgs.nixlore.dev>
In-Reply-To: <291548@nixpkgs.nixlore.dev>
References: <291548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291548#issuecomment-1972242149
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is another PR implementing this, #263717. This is also already possible to configure with `services.tailscale.extraUpFlags = [ "--no-logs-no-support" ];` so I don't think it makes sense to expose this separately unless there's a whole rework of the module to convert all flags into individual options.
