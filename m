From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: interface should be up prior to service finish
Date: Mon, 15 Sep 2025 09:27:27 +0000
Message-ID: <396399.c3291230949@nixpkgs.nixlore.dev>
In-Reply-To: <396399@nixpkgs.nixlore.dev>
References: <396399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396399#issuecomment-3291230949
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- rebased
- removed superfluous changes to make this more targeted 
- removed 'NeedsMachineAuth' state gating. this means its waiting for admin authorization in the console.  nothing for this service to do about it.
- previous changes here: https://github.com/sedlund/nixpkgs/tree/fix-tailscale-up-v3
