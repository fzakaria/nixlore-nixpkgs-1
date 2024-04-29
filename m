From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "dbus: Switch default implementation to broker"
Date: Mon, 29 Apr 2024 11:53:35 +0000
Message-ID: <307731.c2082526630@nixpkgs.nixlore.dev>
In-Reply-To: <307731@nixpkgs.nixlore.dev>
References: <307731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307731#issuecomment-2082526630
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We need a motivation here.
> 
> I am guessing [#297756 (comment)](https://github.com/NixOS/nixpkgs/issues/297756#issuecomment-2082402329) ?

The motivation is https://github.com/NixOS/nixpkgs/issues/302771, which is probably also the reason why @peterhoeg prepared the revert in https://github.com/NixOS/nixpkgs/pull/305273. @Aleksanaa also seems to be in agreement with that reasoning.
