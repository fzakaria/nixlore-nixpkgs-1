From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: interface should be up prior to service finish
Date: Sat, 28 Jun 2025 08:40:43 +0000
Message-ID: <396399.c3015109968@nixpkgs.nixlore.dev>
In-Reply-To: <396399@nixpkgs.nixlore.dev>
References: <396399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396399#issuecomment-3015109968
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, does it make sense to change `systemd.services.tailscaled-autoconnect.serviceConfig.Type to  "exec";`? I can see several people already done that https://github.com/search?q=tailscaled-autoconnect+exec+NOT+is%3Afork+language%3ANix+&type=code , and it doesn't make sense for tailscaled-autoconnect to hang on people during login I think.
