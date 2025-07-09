From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: structuredAttrs breaks phases when nested lists are present in inputs
Date: Wed, 09 Jul 2025 15:22:07 +0000
Message-ID: <422989.c3053061529@nixpkgs.nixlore.dev>
In-Reply-To: <422989@nixpkgs.nixlore.dev>
References: <422989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422989#issuecomment-3053061529
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`toString` is great innit. If we can ban this without cratering eval times, I'm all for it.
