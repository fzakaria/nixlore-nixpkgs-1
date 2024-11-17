From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitlab: 17.2.9 -> 17.5.1
Date: Sun, 17 Nov 2024 21:08:44 +0000
Message-ID: <350901.c2481576567@nixpkgs.nixlore.dev>
In-Reply-To: <350901@nixpkgs.nixlore.dev>
References: <350901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350901#issuecomment-2481576567
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could keep 17.3 and all future stop versions, as dedicated attributes, for at least one NixOS release. This would allow us to always update the gitlab attribute to the latest gitlab version and not brake the upgrade path for anyone.
