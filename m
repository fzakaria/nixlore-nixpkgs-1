From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pdns-recursor: reload service on config change
Date: Sat, 07 Jun 2025 17:36:11 +0000
Message-ID: <414732.c2952790362@nixpkgs.nixlore.dev>
In-Reply-To: <414732@nixpkgs.nixlore.dev>
References: <414732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414732#issuecomment-2952790362
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think even without `.source` is fine: a restartTrigger can be any object.
