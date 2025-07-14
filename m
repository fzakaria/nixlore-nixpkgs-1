From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper channel for requesting new packages?
Date: Mon, 14 Jul 2025 12:59:55 +0000
Message-ID: <425040.c3069531651@nixpkgs.nixlore.dev>
In-Reply-To: <425040@nixpkgs.nixlore.dev>
References: <425040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425040#issuecomment-3069531651
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the issue is not with the template itself.    Even if we don't have such templates people can still open a blank issue and request a package.

The main problem is that when someone opens a package request without also creating a PR, the following can happen:
- No one actually package it and the issue stalls.
- Someone else package it, but often that person do not use the package so further maintenance can't be guaranteed, and the package will eventually be orphaned.

I believe neither of the two outcomes will be beneficial to Nixpkgs.
