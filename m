From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/labeler.yml: add COSMIC topic
Date: Fri, 02 May 2025 17:51:30 +0000
Message-ID: <402913.rc2071957276@nixpkgs.nixlore.dev>
In-Reply-To: <402913.patch.83247c0d415a@nixpkgs.nixlore.dev>
References: <402913@nixpkgs.nixlore.dev> <402913.patch.83247c0d415a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402913#discussion_r2071957276
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/labeler.yml b/.github/labeler.yml
> @@ -32,6 +32,16 @@
>          - .github/**/*
>          - ci/**/*
>  
> +"6.topic: COSMIC":

I noticed this is not sorted correctly - `COSMIC` should be after `coq`.

To make this easier, I opened #403696, which adds keep-sorted comments to this file.
