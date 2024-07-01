From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stalwart-mail: add openFirewall option
Date: Mon, 01 Jul 2024 11:56:17 +0000
Message-ID: <314525.c2199948275@nixpkgs.nixlore.dev>
In-Reply-To: <314525@nixpkgs.nixlore.dev>
References: <314525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314525#issuecomment-2199948275
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pacien Agree on that 👍
`openFirewall` is used by most modules to open TCP ports on all interfaces. I would like to use this since my mail server should be open to the public.
Maybe I could add a note to the description what the option exactly does?
Manually adding the listener ports to allowedTCPPorts is a bit confusing and unclear.
