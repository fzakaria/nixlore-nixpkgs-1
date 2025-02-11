From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.{atd,atdgen-runtime, ...}: 2.15.0 -> 2.16.0
Date: Tue, 11 Feb 2025 05:50:03 +0000
Message-ID: <378289.c2649864188@nixpkgs.nixlore.dev>
In-Reply-To: <378289@nixpkgs.nixlore.dev>
References: <378289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378289#issuecomment-2649864188
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we really need to keep version 2.15 around? Changelog suggests that it should be OK to use `atdgen-runtime` at 2.16 in place of `atdgen`.
