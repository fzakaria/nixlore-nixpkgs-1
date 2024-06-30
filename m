From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-channel: do not set empty nix-path when disabling channels
Date: Sun, 30 Jun 2024 16:13:06 +0000
Message-ID: <273170.c2198610108@nixpkgs.nixlore.dev>
In-Reply-To: <273170@nixpkgs.nixlore.dev>
References: <273170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273170#issuecomment-2198610108
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see two ways to move this forward without breaking users' expectations.
> 
>  * Either print a clear warning in the activation script if the channel data still exists in `/nix/var/...` and can therefore still be found by Nix,

@roberth I agree. I implemented this suggestion in https://github.com/NixOS/nixpkgs/pull/323613, if you'd like to have a look.
