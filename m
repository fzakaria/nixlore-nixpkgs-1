From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: add source provenance to metadata
Date: Mon, 03 Mar 2025 00:36:21 +0000
Message-ID: <386292.c2693006893@nixpkgs.nixlore.dev>
In-Reply-To: <386292@nixpkgs.nixlore.dev>
References: <386292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386292#issuecomment-2693006893
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol Thanks for reviewing and merging!

Would you be able to review and/or merge this one: https://github.com/NixOS/nixpkgs/pull/386276 ?
I created it as kind of "warm up" for the Maven PR. JDOM is just a Java library and I don't think it currently has a maintainer. But the Nix build is simple and easy to review. It clearly downloads an archive with bytecode in it.
