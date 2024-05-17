From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lint on broken recursion structure
Date: Fri, 17 May 2024 17:46:06 +0000
Message-ID: <312345.c2118109004@nixpkgs.nixlore.dev>
In-Reply-To: <312345@nixpkgs.nixlore.dev>
References: <312345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312345#issuecomment-2118109004
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Also, shouldn't we ensure all the builders support the `finalAttrs` pattern in the first place?

yeah, there's a lot of very broken builders that have very broken overrides in general. we should at least fix the standard mkDerivation though.
