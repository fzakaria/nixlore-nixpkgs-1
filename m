From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp3: 3.4.0 -> 3.5.1
Date: Mon, 06 May 2024 19:33:34 +0000
Message-ID: <308916.c2096762608@nixpkgs.nixlore.dev>
In-Reply-To: <308916@nixpkgs.nixlore.dev>
References: <308916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308916#issuecomment-2096762608
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks x86_64 darwin. Switching it to `darwin.apple_sdk_11_0.callPackage` gets past the first error but then we have problems with `tls_protocol_version_t`..
