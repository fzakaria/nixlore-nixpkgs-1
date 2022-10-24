From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inconsistent package versioning
Date: Mon, 24 Oct 2022 09:36:33 +0000
Message-ID: <295045.c1988795045@nixpkgs.nixlore.dev>
In-Reply-To: <295045@nixpkgs.nixlore.dev>
References: <295045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295045#issuecomment-1988795045
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Related?
> 
> [NixOS/rfcs#107](https://github.com/NixOS/rfcs/pull/107)

There is both the version attribute and the attribute name to consider.

In Nixpkgs Python packages set the guideline is that attributes names have to be lowercase and can have dashes. To indicate a variant an underscore should be used between the original attribute name and the variant suffix. Note this isn't used throughout yet.
