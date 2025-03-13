From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/onlyoffice: Fails to Activate Only Office
Date: Thu, 13 Mar 2025 15:37:29 +0000
Message-ID: <384842.c2721693217@nixpkgs.nixlore.dev>
In-Reply-To: <384842@nixpkgs.nixlore.dev>
References: <384842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384842#issuecomment-2721693217
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you share your complete configuration (or a 'minimal' configuration showing the problem)?

I saw a similar problem, but it turns out it was caused by the fact that I had several incompatible services configured to be served at the same hostname.
