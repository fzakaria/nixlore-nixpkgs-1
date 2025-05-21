From: "henningphan" <henningphan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feat: support providing a secret file to frp service
Date: Wed, 21 May 2025 20:53:09 +0000
Message-ID: <391108.c2899205992@nixpkgs.nixlore.dev>
In-Reply-To: <391108@nixpkgs.nixlore.dev>
References: <391108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391108#issuecomment-2899205992
X-GitHub-Login: henningphan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/409546

Turns out you can pass environment file to services, and that frp supports using env values in the config.
