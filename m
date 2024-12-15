From: "David-Kopczynski" <David-Kopczynski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.uptime-kuma.settings.DATA_DIR is not defined as default value
Date: Sun, 15 Dec 2024 14:42:30 +0000
Message-ID: <324105.c2543899658@nixpkgs.nixlore.dev>
In-Reply-To: <324105@nixpkgs.nixlore.dev>
References: <324105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324105#issuecomment-2543899658
X-GitHub-Login: David-Kopczynski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like this should be updated or mentioned in the `services.uptime-kuma.settings`, as the reference to https://github.com/louislam/uptime-kuma/wiki/Environment-Variables mentions `DATA_DIR` as a valid option. I tried symlinking but ultimately settled with the default location of `/var/lib/private/uptime-kuma`.
