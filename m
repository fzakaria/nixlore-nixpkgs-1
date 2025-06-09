From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dn42-cacert: init at 0-unstable-2016-01-16
Date: Mon, 09 Jun 2025 11:27:17 +0000
Message-ID: <415051.c2955514285@nixpkgs.nixlore.dev>
In-Reply-To: <415051@nixpkgs.nixlore.dev>
References: <415051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415051#issuecomment-2955514285
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The license of DN42 root CA is still unclear.
> 
> see: https://groups.io/g/dn42/topic/113536491

Public certificate files themselves typically cannot be copyrighted because:

1. Factual data: Certificates contain cryptographic keys and metadata that are considered factual information rather than creative expression
2. Functional nature: They serve a purely functional purpose in cryptographic operations
3. Lack of creativity: The certificate format and content are determined by technical standards (X.509), leaving no room for creative choices

So we can put this under public domain or CC0
