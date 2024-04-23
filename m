From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Tarball job optimizations
Date: Tue, 23 Apr 2024 06:46:58 +0000
Message-ID: <306095.c2071531690@nixpkgs.nixlore.dev>
In-Reply-To: <306095@nixpkgs.nixlore.dev>
References: <306095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306095#issuecomment-2071531690
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Building a list of tarballs? We throw it out anyway!

I haven't looked now so far, but I thought that some of the expensive parts were there in order to evaluate stuff that normally doesn't get evaluated due to laziness, so that we find more evaluation errors.
