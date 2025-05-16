From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document security expectations for new packages
Date: Fri, 16 May 2025 22:48:51 +0000
Message-ID: <405187.c2887804664@nixpkgs.nixlore.dev>
In-Reply-To: <405187@nixpkgs.nixlore.dev>
References: <405187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405187#issuecomment-2887804664
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about one more rule?

Packages with large attack surfaces (e.g. browsers) require an active committer as a maintainer, so that security updates can be delivered swiftly (usually within 48 hours, but at most 7 days). 

This is so there is no reliance on review resources we don't have, which would hinder shipping security updates and also to prevent that the package will effectively be maintained through @r-ryantm, that bumps the package in uncertain intervals that cannot be controlled or relied upon.
