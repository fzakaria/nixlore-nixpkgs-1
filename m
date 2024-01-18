From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio: patch to fix libobs.po on arm64
Date: Thu, 18 Jan 2024 21:36:22 +0000
Message-ID: <275221.c1899240004@nixpkgs.nixlore.dev>
In-Reply-To: <275221@nixpkgs.nixlore.dev>
References: <275221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275221#issuecomment-1899240004
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Conflicts shouldn't be an issue if upstream's fixing it on the next release. As mentioned in https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#patches:

> Patches available online should be retrieved using fetchpatch.

I'd prefer to adhere to the guidelines here.
