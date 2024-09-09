From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: fail if we can't set up bootloader
Date: Mon, 09 Sep 2024 07:22:17 +0000
Message-ID: <340522.c2337325998@nixpkgs.nixlore.dev>
In-Reply-To: <340522@nixpkgs.nixlore.dev>
References: <340522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340522#issuecomment-2337325998
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It makes sense, the only problem I see is that if `switch-to-configuration` fails it will leave some left over bind mounts.
