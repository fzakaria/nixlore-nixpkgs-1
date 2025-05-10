From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sat, 10 May 2025 18:12:51 +0000
Message-ID: <361571.c2869072380@nixpkgs.nixlore.dev>
In-Reply-To: <361571@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#issuecomment-2869072380
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the logs, I suspected you had some API authentication enabled. I'll test that out, there must be a way for the script to automatically authenticate itself.

For pihole-web, there's no systemd service, but they remain as separate NixOS modules. I can merge the web module into FTL, move the options under `pihole-ftl.web` perhaps. Do you think that's more reasonable / simpler?
