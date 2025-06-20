From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging 25.05] python313: 3.13.4 -> 3.13.5
Date: Fri, 20 Jun 2025 07:20:01 +0000
Message-ID: <416629.c2990097916@nixpkgs.nixlore.dev>
In-Reply-To: <416629@nixpkgs.nixlore.dev>
References: <416629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416629#issuecomment-2990097916
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see no need to rush this into 25.05.  (Even no security fixes claimed?)  Patch-level bumps of python commonly cause issues.  Let this hit nixpkgs master/unstable first.
