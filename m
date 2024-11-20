From: "ImUrX" <ImUrX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slimevr, slimevr-server: init at 0.13.2
Date: Wed, 20 Nov 2024 22:10:04 +0000
Message-ID: <356873.c2489638853@nixpkgs.nixlore.dev>
In-Reply-To: <356873@nixpkgs.nixlore.dev>
References: <356873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356873#issuecomment-2489638853
X-GitHub-Login: ImUrX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm really not sure how to satisfy the `nixpkgs-vet` with multiple packages from the same `src` under `by-name`. I think this is right from reading https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md, but maybe not.

from what i understand each package should have its own directory instead of sharing it with another one, guessing that from how most unwrapped packages are not on the same directory as their wrapped counterparts
