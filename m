From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geo: init at 1.1
Date: Sun, 07 Jul 2024 07:08:19 +0000
Message-ID: <323744.c2212349134@nixpkgs.nixlore.dev>
In-Reply-To: <323744@nixpkgs.nixlore.dev>
References: <323744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323744#issuecomment-2212349134
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like [we cannot change the constant version](https://github.com/golang/go/issues/63372) in https://github.com/MetaCubeX/geo/blob/d76155814f3ad4668dce36cabfb536f373683262/constant.go#L4

Just sed it?
