From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: harden systemd unit, add more options.
Date: Sun, 27 Oct 2024 17:11:45 +0000
Message-ID: <350737.r2397594672@nixpkgs.nixlore.dev>
In-Reply-To: <350737@nixpkgs.nixlore.dev>
References: <350737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350737#pullrequestreview-2397594672
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it would be a good idea to either shared a set of definitions, or remove used options from the copied file..

Isn't the reason for the equivalent configuration that VM uses the prometheus libraries internally? If so, I'm inclined to agree.

Anyways, I'd like to defer to the VM maintainers, I'm only a user and don't use the scraping part (push agent). cc @leona-ya @yorickvP @Shawn8901 @ivan.
