From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerd-fonts: passthru patchedName
Date: Sat, 29 Mar 2025 17:34:49 +0000
Message-ID: <394065.c2763854296@nixpkgs.nixlore.dev>
In-Reply-To: <394065@nixpkgs.nixlore.dev>
References: <394065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394065#issuecomment-2763854296
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm IIRC @rc-zb have discussed this in https://github.com/NixOS/nixpkgs/pull/354543#issuecomment-2473906627 - there are many font families that could be used in such configuration files per font package. The `patchedName` doesn't necessarily correspond to one of them, and even it it does, it might be superficially a specific one.
