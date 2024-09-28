From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/etc/keyd/default.conf` isn't an INI
Date: Sat, 28 Sep 2024 19:31:05 +0000
Message-ID: <345167.c2380873871@nixpkgs.nixlore.dev>
In-Reply-To: <345167@nixpkgs.nixlore.dev>
References: <345167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345167#issuecomment-2380873871
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `extraConfig` as a workaround: https://search.nixos.org/options?channel=unstable&show=services.keyd.keyboards.%3Cname%3E.extraConfig&from=0&size=50&sort=relevance&type=packages&query=keyd
