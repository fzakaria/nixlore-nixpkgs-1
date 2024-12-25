From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suyu: init at 0.0.4
Date: Wed, 25 Dec 2024 23:29:35 +0000
Message-ID: <368117.c2562022886@nixpkgs.nixlore.dev>
In-Reply-To: <368117@nixpkgs.nixlore.dev>
References: <368117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368117#issuecomment-2562022886
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi,
> 
> Is possible to backport this package to 24.11 ?
> 
> Best Regards

Possible it is but I don't think it fits the purpose of the stable branch. I did a overlay that exposes unstable as `pkgs.unstable` and stopped worrying about this tho.
