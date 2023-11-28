From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos-provided systemd hardening options are prone to cause problems for downstream users
Date: Tue, 28 Nov 2023 14:09:23 +0000
Message-ID: <270637.c1829918563@nixpkgs.nixlore.dev>
In-Reply-To: <270637@nixpkgs.nixlore.dev>
References: <270637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270637#issuecomment-1829918563
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we're talking about systemd hardening - what if we had an alternative systemd module, where all hardening was already set to most strict possible values? Basically make the hardening optout instead of optin just like eg. IAM works. 

ofc all of this could be easily overridable like you explained above.

also, instead of doing this change treewide, just provide an alternative and gradually we would have more and more hardened services, I'm not sure if anyone has pulled this out yet
