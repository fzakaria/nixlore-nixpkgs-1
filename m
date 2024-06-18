From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/redis: allow to move the state directory
Date: Tue, 18 Jun 2024 06:59:30 +0000
Message-ID: <320607.c2175296217@nixpkgs.nixlore.dev>
In-Reply-To: <320607@nixpkgs.nixlore.dev>
References: <320607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320607#issuecomment-2175296217
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this limit the placement of directory under /var/lib.

What about using a bind mount on top of /var/lib/STATE_DIRECTORY? Doesn't that work and is simpler (works for all services without NixOS module changes)?
