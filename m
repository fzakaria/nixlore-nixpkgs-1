From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mastodon: chroot into mastodon home directory to prevent error
Date: Fri, 02 May 2025 01:22:41 +0000
Message-ID: <392447.c2846103620@nixpkgs.nixlore.dev>
In-Reply-To: <392447@nixpkgs.nixlore.dev>
References: <392447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392447#issuecomment-2846103620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about ``sudo -u mastodon bash -c "cd /var/lib/mastodon/ && mastodon-tootctl $@"``?
