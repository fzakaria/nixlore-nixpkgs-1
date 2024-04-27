From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: migrate some packages to finalAttrs, also reference lib explicitly in meta
Date: Sat, 27 Apr 2024 11:27:41 +0000
Message-ID: <307188.c2080459203@nixpkgs.nixlore.dev>
In-Reply-To: <307188@nixpkgs.nixlore.dev>
References: <307188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307188#issuecomment-2080459203
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Aleksanaa I do have some other packages, which should be moved to `finalAttrs` as well, would it be fine to include them in this PR?

Okay, like `treewide: migrate my packages to finalAttrs`

Also you can get rid of `meta = with lib;` altogether, or you may accidentally use `lib.version`
