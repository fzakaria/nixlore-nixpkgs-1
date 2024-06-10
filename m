From: "selfuryon" <selfuryon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kcl: refactor
Date: Mon, 10 Jun 2024 13:26:55 +0000
Message-ID: <317827.c2158381165@nixpkgs.nixlore.dev>
In-Reply-To: <317827@nixpkgs.nixlore.dev>
References: <317827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317827#issuecomment-2158381165
X-GitHub-Login: selfuryon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> dunno, why I have ` This PR does not cleanly list package outputs after merging`, and internally the error:
> 
> ```
> error: path '/nix/store/hnaydb7kpmjq1hhds1flah08gwxw26cy-source.drv' is not valid
> ```
> 
> Locally `kclvm` is working...

Looks like fixed after importing `Cargo.lock` directly to the package. Got the idea from here https://github.com/NixOS/nixpkgs/pull/284172#issuecomment-1913442916
