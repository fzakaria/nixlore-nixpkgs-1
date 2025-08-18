From: "hansat299" <hansat299@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: salt-api within salt
Date: Mon, 18 Aug 2025 13:15:11 +0000
Message-ID: <305786.c3196808404@nixpkgs.nixlore.dev>
In-Reply-To: <305786@nixpkgs.nixlore.dev>
References: <305786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305786#issuecomment-3196808404
X-GitHub-Login: hansat299
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your mail, the salt-api package as part of the salt package is too complicated for me to build a package.

After all, currently the salt package has a blocking issue, see [discource 67479 ](https://discourse.nixos.org/t/after-upgrade-to-nixos-25-05-salt-minion-master-service-fails-to-start/67479). I changed the salt minion/master module locally to enable some salt execution modules. I am afraid the salt package will not be operational anymore.
