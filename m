From: "ostrolucky" <ostrolucky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualisation.containers.enable=true && virtualisation.podman.enable=false causes network connectivity fail in containers run by root
Date: Tue, 28 Nov 2023 18:51:53 +0000
Message-ID: <270711.c1830482280@nixpkgs.nixlore.dev>
In-Reply-To: <270711@nixpkgs.nixlore.dev>
References: <270711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270711#issuecomment-1830482280
X-GitHub-Login: ostrolucky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I was celebrating my solution of adding `virtualisation.podman.enable=true` prematurely. I was trying to minimize the reproducer in my config and now even reverting all changes and applying changes from config which fixed the connection issues (simply adding `virtualisation.podman.enable=true`) do not help. I have also tried reverting to earlier generation with no avail.
