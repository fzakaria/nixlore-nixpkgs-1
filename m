From: "jordan-bravo" <jordan-bravo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: forticlient
Date: Sun, 10 Nov 2024 13:02:05 +0000
Message-ID: <267158.c2466726954@nixpkgs.nixlore.dev>
In-Reply-To: <267158@nixpkgs.nixlore.dev>
References: <267158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267158#issuecomment-2466726954
X-GitHub-Login: jordan-bravo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [openfortivpn](https://github.com/adrienverge/openfortivpn) does not work with our corporation's config, but forticlient on Fedora works perfectly. Would love to see this in the packages as I'm slowly migrating to nixos.

I'm in the same situation. I have to connect to Forticlient with SSO which openfortivpn doesn't support. I tried using its SSO plugin but no luck. I can only connect by installing the [Forticlient rpm on Fedora or the Forticlient deb on Ubuntu](https://www.fortinet.com/support/product-downloads/linux).

Would love to completely move to NixOS for my work device but Forticlient is the only missing software preventing me.
