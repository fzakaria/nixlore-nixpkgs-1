From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxsuite: ctestCheckHook + disable failing one
Date: Wed, 18 Jun 2025 12:30:54 +0000
Message-ID: <417664.c2984008471@nixpkgs.nixlore.dev>
In-Reply-To: <417664@nixpkgs.nixlore.dev>
References: <417664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417664#issuecomment-2984008471
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, that is an issue with ctestCheckHook and spaces

Yeah, spaces don't work without `__structuredAttrs`. You can enable it though for this derivation and spaces should work fine.
