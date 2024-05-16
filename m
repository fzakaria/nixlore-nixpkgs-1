From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/shadow: introduce security.shadow.enable
Date: Thu, 16 May 2024 12:20:33 +0000
Message-ID: <312187.c2115102842@nixpkgs.nixlore.dev>
In-Reply-To: <312187@nixpkgs.nixlore.dev>
References: <312187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312187#issuecomment-2115102842
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd add an assertion for `shadow.enable=false -> greetd.enable = true`
