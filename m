From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jellyfin IPv6 Incompatibility
Date: Tue, 03 Dec 2024 09:07:29 +0000
Message-ID: <361204.c2513934583@nixpkgs.nixlore.dev>
In-Reply-To: <361204@nixpkgs.nixlore.dev>
References: <361204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361204#issuecomment-2513934583
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe your ipv6 setup is broken and `networking.enableIPv6` just works around it. However this is not a proper fix because people with working ipv6 won't have this issue.
