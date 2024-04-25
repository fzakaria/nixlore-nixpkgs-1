From: "jdev082" <jdev082@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] junest: init at 7.4.8
Date: Thu, 25 Apr 2024 22:58:55 +0000
Message-ID: <306644.c2078303898@nixpkgs.nixlore.dev>
In-Reply-To: <306644@nixpkgs.nixlore.dev>
References: <306644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306644#issuecomment-2078303898
X-GitHub-Login: jdev082
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not a big deal, but during setup I get
> 
> ```
> /nix/store/57g7mn1x46ywczv140gsn1s64zry6pr6-junest-7.4.8/lib/core/common.sh: line 128: wget: command not found
> ```
> 
> it still works because it falls back to curl ( i wonder why curl is installed on my system )

I've added wget as a buildInput so it doesn't fall back
