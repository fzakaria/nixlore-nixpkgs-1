From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/emacs: Remove absolute paths from documentation
Date: Thu, 30 Nov 2023 12:47:42 +0000
Message-ID: <270096.r1757393054@nixpkgs.nixlore.dev>
In-Reply-To: <270096@nixpkgs.nixlore.dev>
References: <270096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270096#pullrequestreview-1757393054
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.emacs.package` is indeed confusing and removing it is good.

However, absolute paths are not confusing.  I would even say their meanings are pretty clear to me.
