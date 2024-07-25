From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dependency-track: init at 4.11.6
Date: Thu, 25 Jul 2024 10:54:00 +0000
Message-ID: <328669.c2250043792@nixpkgs.nixlore.dev>
In-Reply-To: <328669@nixpkgs.nixlore.dev>
References: <328669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328669#issuecomment-2250043792
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 328669` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 2 packages blacklisted:
> 33 packages built:
> 
> Why so many packages are being built?

Do to the change in `buildMavenPackage` as stated above.
