From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mold adapter can no longer be used with llvmPackages_16.stdenv / gcc13Stdenv
Date: Wed, 18 Oct 2023 15:19:20 +0000
Message-ID: <261825.c1768720251@nixpkgs.nixlore.dev>
In-Reply-To: <261825@nixpkgs.nixlore.dev>
References: <261825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261825#issuecomment-1768720251
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The easiest solution would be to set `allowedRequisites` to `null`, see https://github.com/NixOS/nixpkgs/pull/261856.
