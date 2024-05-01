From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove `multiArch=false` and wrong usage of `extraPkgs`
Date: Wed, 01 May 2024 11:53:09 +0000
Message-ID: <279260.r2033500985@nixpkgs.nixlore.dev>
In-Reply-To: <279260@nixpkgs.nixlore.dev>
References: <279260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279260#pullrequestreview-2033500985
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think we're looking at remnants of previous iterations of this interface where there was support for multiple versions of the appimage format. These days, everything just uses wrapType2 IIRC.

Appimage support in general needs some cleanup.

This LGTM.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
