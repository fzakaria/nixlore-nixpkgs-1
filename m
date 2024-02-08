From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certbot-full: fix build
Date: Thu, 08 Feb 2024 16:59:37 +0000
Message-ID: <286836.c1934551495@nixpkgs.nixlore.dev>
In-Reply-To: <286836@nixpkgs.nixlore.dev>
References: <286836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286836#issuecomment-1934551495
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 286836` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python312Packages.certbot-dns-cloudflare
- python312Packages.certbot-dns-cloudflare.dist
- python312Packages.certbot-dns-rfc2136
- python312Packages.certbot-dns-rfc2136.dist
- python312Packages.certbot-dns-route53
- python312Packages.certbot-dns-route53.dist

  10 packages built:

- python311Packages.certbot-dns-cloudflare
- python311Packages.certbot-dns-cloudflare.dist
- python311Packages.certbot-dns-google
- python311Packages.certbot-dns-google.dist
- python311Packages.certbot-dns-ovh
- python311Packages.certbot-dns-ovh.dist
- python311Packages.certbot-dns-rfc2136
- python311Packages.certbot-dns-rfc2136.dist
- python311Packages.certbot-dns-route53
- python311Packages.certbot-dns-route53.dist
