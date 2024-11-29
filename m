From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: don't disable IPC
Date: Fri, 29 Nov 2024 18:33:51 +0000
Message-ID: <360008.c2508293577@nixpkgs.nixlore.dev>
In-Reply-To: <360008@nixpkgs.nixlore.dev>
References: <360008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360008#issuecomment-2508293577
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You need to have a location which presumably uses complex regexs.
> 
> Didn't find a suitable variant.

I currently lack the time to further A/B test this against all my services to nail it down to a specific regex.
