From: "tanneberger" <tanneberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bird2: add option to disable auto reload
Date: Wed, 17 Jan 2024 19:08:47 +0000
Message-ID: <281606.r1827996304@nixpkgs.nixlore.dev>
In-Reply-To: <281606@nixpkgs.nixlore.dev>
References: <281606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281606#pullrequestreview-1827996304
X-GitHub-Login: tanneberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

**Important** Change because you really don't want to restart/reload  systemd-unit hence nicely kill all the BGB session waking up NOC people in the night.

Reviewed-by: tanneberger <tanneberger@users.noreply.github.com>
