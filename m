From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: structuredAttrs breaks phases when nested lists are present in inputs
Date: Wed, 09 Jul 2025 15:20:36 +0000
Message-ID: <422989.c3053056901@nixpkgs.nixlore.dev>
In-Reply-To: <422989@nixpkgs.nixlore.dev>
References: <422989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422989#issuecomment-3053056901
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm surprised that it works for non-structuredAttrs - and would say we should just try to outright forbid this entirely, no matter what structuredAttrs does?
