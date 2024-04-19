From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/podgrab: add user/group/dataDirectory options
Date: Fri, 19 Apr 2024 04:46:24 +0000
Message-ID: <297805.r2010499031@nixpkgs.nixlore.dev>
In-Reply-To: <297805@nixpkgs.nixlore.dev>
References: <297805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297805#pullrequestreview-2010499031
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Doesn't look compatible with `DynamicUser` since it may write outside of StateDirectory so using a static user seems best.

Reviewed-by: Princemachiavelli <Princemachiavelli@users.noreply.github.com>
