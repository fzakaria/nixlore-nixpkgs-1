From: "daniellaing" <daniellaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sslmate: 1.10.0 -> 1.10.1
Date: Fri, 11 Dec 2026 14:47:50 +0000
Message-ID: <599827.r6300713219@nixpkgs.nixlore.dev>
In-Reply-To: <599827@nixpkgs.nixlore.dev>
References: <599827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599827#pullrequestreview-6300713219
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Approved

Upstream changelog
v1.10.1 (2026-12-07)
 * Change the default value of the ecdsa_curve option to secp384r1
   (aka P-384) (previously prime256v1, aka P-256). P-256 is now
   believed to be insecure and should not be used for new certificates.
   Support for P-256 may be removed in the future.
 * Change the default value of the rsa_bits option (the RSA modulus size)
   to 3072 (previously 2048). Confidence in 2048-bit RSA has been reduced.

Checked
- [x] Package builds successfully on x86_64 linux: `nix build github:r-ryantm/nixpkgs/13256a374eb5a86a20c694154a21a275b7b96a2d#sslmate`
- [x] Diff is version and hashes only

Reviewed-by: daniellaing <daniellaing@users.noreply.github.com>
