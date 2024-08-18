From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta: warn about misinterpreted *Array variables
Date: Sun, 18 Aug 2024 00:57:44 +0000
Message-ID: <335110.c2295048171@nixpkgs.nixlore.dev>
In-Reply-To: <335110@nixpkgs.nixlore.dev>
References: <335110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335110#issuecomment-2295048171
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now imagine all the derivations that *aren’t* in Nixpkgs :)

For `pytestFlagsArray`/`unittestFlagsArray` – someone said that the python setup code specifically makes it work? Can we check whether that’s true and maybe skip the error for it if so? Do those derivations trigger the warning in the Bash?
