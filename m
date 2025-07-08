From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: remove dependencies on build time only dependencies
Date: Tue, 08 Jul 2025 07:34:03 +0000
Message-ID: <423266.c3047720814@nixpkgs.nixlore.dev>
In-Reply-To: <423266@nixpkgs.nixlore.dev>
References: <423266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423266#issuecomment-3047720814
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On further though, while unvendoring is always nice, the patch is quite large and not very upstreamable. Would moving the build directory to `dev` output and patching only the [path in phpize](https://github.com/php/php-src/blob/64e2832bc8065f24c4d273075608f33826c71fd8/scripts/phpize.in#L7) work?
