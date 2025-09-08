From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider moving php8XPackages to by-name
Date: Mon, 08 Sep 2025 06:04:34 +0000
Message-ID: <416911.c3264733053@nixpkgs.nixlore.dev>
In-Reply-To: <416911@nixpkgs.nixlore.dev>
References: <416911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416911#issuecomment-3264733053
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct, we can do that, but this is about the users. They want all the tools on the same version in their dev environment, where they need to be able to choose.

If my project is on php82 then I want to use all the tools from the same version. Or have everything using 84, but keep php-cs-fixer on 83, because that didn't have 84 support for a long time (84 has only been supported for like 2 months).

The motivation is fine by itself, but not for the list of packages you want to move to by-name. Paratest, for example, should do exactly the same on all supported PHP versions, otherwise it's a bug. That's not the case for everything.
