From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: move paperless-manage to proper systemPackage
Date: Fri, 27 Dec 2024 17:19:54 +0000
Message-ID: <367496.c2563889003@nixpkgs.nixlore.dev>
In-Reply-To: <367496@nixpkgs.nixlore.dev>
References: <367496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367496#issuecomment-2563889003
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this also breaks with `sudo-rs`, as it doesn't implement `--preserve-env`.
