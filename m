From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atlassian-cli: unable to install package
Date: Sat, 27 Sep 2025 15:12:16 +0000
Message-ID: <419539.c3341849048@nixpkgs.nixlore.dev>
In-Reply-To: <419539@nixpkgs.nixlore.dev>
References: <419539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419539#issuecomment-3341849048
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am also not able to install it in NixOS.
> 
> Maybe [this install guide](https://developer.atlassian.com/cloud/acli/guides/install-linux/) is helpful to update the nix-file?

I'm not sure whether `atlassian-cli` and `acli` refer to the same package. The latest version of `acli` is `1.3.4`, while `atlassian-cli` is already at` 9.6.0` in nixpkgs. If they are different, we should init `acli` first and then drop this one.
