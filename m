From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.gonic.enable Fails nixos-rebuild
Date: Fri, 07 Jun 2024 22:12:13 +0000
Message-ID: <313254.c2155639595@nixpkgs.nixlore.dev>
In-Reply-To: <313254@nixpkgs.nixlore.dev>
References: <313254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313254#issuecomment-2155639595
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if they're really required (and it seems that they are, given that some other settings are marked "optional"), there should be some assertions added to give a good error message
