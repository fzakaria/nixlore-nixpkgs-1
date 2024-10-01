From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] build-support/ocaml: deprecate minimumOCamlVersion (pass 2)
Date: Tue, 01 Oct 2024 14:01:14 +0000
Message-ID: <345708.c2386059096@nixpkgs.nixlore.dev>
In-Reply-To: <345708@nixpkgs.nixlore.dev>
References: <345708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345708#issuecomment-2386059096
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t get the point of this change. You change an undocumented attribute to give it another undocumented name.

Note that this change may break existing code outside of `nixpkgs` and brings no benefit.
