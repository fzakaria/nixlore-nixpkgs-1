From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: build webapp from source
Date: Fri, 03 Jan 2025 13:04:51 +0000
Message-ID: <370450.c2569193806@nixpkgs.nixlore.dev>
In-Reply-To: <370450@nixpkgs.nixlore.dev>
References: <370450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370450#issuecomment-2569193806
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > About the package-lock.json issue:
> > https://github.com/NixOS/nixpkgs/blob/7040b460e4f4c08e4e02753c71b9e1cae840ff9f/pkgs/by-name/br/bruno/package.nix#L30
> 
> Will this hack work when I also updated `package.json`?

It only fills the gaps in package-lock.json which in some cases can have resolved and hash missing and that makes the vendor fetcher skip these packages.
