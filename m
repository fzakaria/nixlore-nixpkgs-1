From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: error while loading secretFile
Date: Mon, 22 Dec 2025 11:01:52 +0000
Message-ID: <386112.c3681580420@nixpkgs.nixlore.dev>
In-Reply-To: <386112@nixpkgs.nixlore.dev>
References: <386112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386112#issuecomment-3681580420
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a problem with how PHP works (I didn't find any documentation on this, I documented this after spending a while on digging myself through the interpreter's source-code).

I'd either close this as this is nothing we can do about it. Or do you think we should just flip the default given it's the most common way of deploying nextcloud? (cc @provokateurin )
