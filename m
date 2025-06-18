From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Wed, 18 Jun 2025 21:12:52 +0000
Message-ID: <406725.c2985708740@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-2985708740
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unrelated to meshnet:
> 
> Does google search works ok for you in firefox (possibly in other browsers), when you connect to nordvpn?
> 
> For me searching in google in Firefox timeouts when I'm connected to any `nordvpn` server. Opening some sites work, like nordvpn.com, however e.g. github.com / google.com seem to timeout. Note that curl works ok for me, this is very weird.
> 
> I tried switching VPN technology to `OpenVPN` from `NordLynx` and it seems to fix the issue:
> 
> ```shell
> nordvpn set technology openvpn
> ```
> 
> Have you experienced anything similar? I tried with the latest commit from https://github.com/SanferDsouza/nixpkgs/tree/nordvpn.

hmm I'm experiencing the same issue too. `curl ipinfo.io` works but `curl www.google.com` doesn't work. Looking into it ...
