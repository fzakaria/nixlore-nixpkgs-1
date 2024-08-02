From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `security.acme.certs.<name>.dnsProvider = "acme-dns"` permissions error
Date: Fri, 02 Aug 2024 15:51:28 +0000
Message-ID: <331805.c2265689284@nixpkgs.nixlore.dev>
In-Reply-To: <331805@nixpkgs.nixlore.dev>
References: <331805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331805#issuecomment-2265689284
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is due to systemd protections configured on the service unit (acme-$domain.service). Is it possible for you to place those 2 config files under /var/lib/acme instead and give it a shot?
