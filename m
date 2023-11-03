From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JACK applications can no longer connect to pipewire with JACK support
Date: Fri, 03 Nov 2023 04:49:39 +0000
Message-ID: <265128.c1791890506@nixpkgs.nixlore.dev>
In-Reply-To: <265128@nixpkgs.nixlore.dev>
References: <265128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265128#issuecomment-1791890506
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well the `pipewire.jack.enable` option should set it, so something must be unsetting it.
