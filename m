From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden: 2023.10.1 -> 2023.12.0
Date: Sun, 10 Dec 2023 01:42:09 +0000
Message-ID: <272541.c1848827428@nixpkgs.nixlore.dev>
In-Reply-To: <272541@nixpkgs.nixlore.dev>
References: <272541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272541#issuecomment-1848827428
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> TypeError: Cannot read properties of undefined (reading 'deleteBiometricKey')

Reading through the `bitwarden/clients` code this simply doesn't seem to be implemented for Linux.
