From: "LazyStability" <LazyStability@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: high CPU usage when not connected to internet
Date: Fri, 27 Jun 2025 14:25:34 +0000
Message-ID: <418259.c3013264809@nixpkgs.nixlore.dev>
In-Reply-To: <418259@nixpkgs.nixlore.dev>
References: <418259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418259#issuecomment-3013264809
X-GitHub-Login: LazyStability
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build `telegram-desktop` on `x86_64-linux` from nixpkgs `3e3afe5` and disabled its network access using firejail:
 `firejail --net=none ./result/bin/telegram-desktop`
CPU usage seems normal even without disabling the animations. Hope that helps
