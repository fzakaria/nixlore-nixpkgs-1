From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] presenterm: fix `sixel` feature support
Date: Thu, 22 May 2025 22:44:04 +0000
Message-ID: <409823.c2902768885@nixpkgs.nixlore.dev>
In-Reply-To: <409823@nixpkgs.nixlore.dev>
References: <409823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409823#issuecomment-2902768885
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mold doesn’t support macOS as a target platform. The version of mold that does (sold) was archived after Apple released ld-prime. Neither sold nor ld-prime are packaged in nixpkgs (and ld-prime can’t be packaged because there’s no source available). If this crash is reproducible, my recommendation is to use LLD on Darwin.
