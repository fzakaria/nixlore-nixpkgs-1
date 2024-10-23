From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prowlarr: add user, group, and dataDir options
Date: Wed, 23 Oct 2024 15:46:41 +0000
Message-ID: <350715.c2432689294@nixpkgs.nixlore.dev>
In-Reply-To: <350715@nixpkgs.nixlore.dev>
References: <350715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350715#issuecomment-2432689294
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prowlarr isn't _expected_ to share its files with any other services, I think `DynamicUser` is the right solution for ~99.9% of users. I would recommend you take care of this configuration quirk in your system configuration instead.
