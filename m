From: "KireinaHoro" <KireinaHoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] webdav: 5.3.0 -> 5.4.2
Date: Wed, 23 Oct 2024 09:39:21 +0000
Message-ID: <348380.c2431511096@nixpkgs.nixlore.dev>
In-Reply-To: <348380@nixpkgs.nixlore.dev>
References: <348380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348380#issuecomment-2431511096
X-GitHub-Login: KireinaHoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5.3.0 introduced a regression that didn't parse the `{env}USERNAME_VAR` any more: https://github.com/hacdias/webdav/issues/190 .  Before this is merged, a setup that stores the password in `sops` wouldn't work
