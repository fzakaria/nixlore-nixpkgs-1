From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: add patch to fix hydra failure
Date: Sat, 10 Aug 2024 21:35:46 +0000
Message-ID: <333764.rc1712744798@nixpkgs.nixlore.dev>
In-Reply-To: <333764.rc1712740189@nixpkgs.nixlore.dev>
References: <333764@nixpkgs.nixlore.dev> <333764.rc1712740189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333764#discussion_r1712744798
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/4.16/0001-xen-fig-geneneration-4.16.patch b/pkgs/applications/virtualization/xen/4.16/0001-xen-fig-geneneration-4.16.patch
> @@ -0,0 +1,16 @@
> +Remove an unecessary pipe that was causing

Fixed.
