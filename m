From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.12-certbot-dns-cloudflare-3.1.0
Date: Sat, 08 Feb 2025 11:40:24 +0000
Message-ID: <380202.c2645134252@nixpkgs.nixlore.dev>
In-Reply-To: <380202@nixpkgs.nixlore.dev>
References: <380202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380202#issuecomment-2645134252
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`certbot-dns-cloudflare` doesn't support [later](https://github.com/certbot/certbot/blob/main/certbot-dns-cloudflare/setup.py#L9-L13) `cloudflare` releases yet .
