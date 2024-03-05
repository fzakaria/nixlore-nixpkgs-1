From: "aorith" <aorith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] silverbullet: init at 0.7.6
Date: Tue, 05 Mar 2024 10:44:02 +0000
Message-ID: <291346.c1978467881@nixpkgs.nixlore.dev>
In-Reply-To: <291346@nixpkgs.nixlore.dev>
References: <291346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291346#issuecomment-1978467881
X-GitHub-Login: aorith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I tested both Linux and MacOS. Actually as long as we have a version of Deno compatible in nixpkgs it will work fine. There are binary releases (it's a work in progress) but those will be harder to port to Nix and also support less architectures than using Deno directly, it's also the same way the official docker images are using now.
