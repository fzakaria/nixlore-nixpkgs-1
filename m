From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_{13,14}{,_hardened}: remove
Date: Mon, 23 Jun 2025 19:35:22 +0000
Message-ID: <418956.c2997720680@nixpkgs.nixlore.dev>
In-Reply-To: <418956@nixpkgs.nixlore.dev>
References: <418956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418956#issuecomment-2997720680
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion an upstream EOL kernel should be dropped the moment an upstream stable release for the newest series comes out that doesn't update the EOL kernel, and I suppose for consistency for downstream variants like hardened it would be fine to leave it until there's a new release of any other hardened kernel version.
