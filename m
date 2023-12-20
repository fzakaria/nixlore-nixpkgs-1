From: "adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possible to improve error messages from nixos containers?
Date: Wed, 20 Dec 2023 13:49:21 +0000
Message-ID: <271875.c1864507666@nixpkgs.nixlore.dev>
In-Reply-To: <271875@nixpkgs.nixlore.dev>
References: <271875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271875#issuecomment-1864507666
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

at least its not `OCI runtime exec failed: exec failed: container_linux.go:380: starting container process caused: no such file or directory: unknown`, which in my opinion is much worse. But what's being redacted here seems to be the derivation. probably because its not set to inherit or required.
