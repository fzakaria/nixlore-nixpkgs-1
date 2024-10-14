From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy LLVM Version Removal
Date: Mon, 14 Oct 2024 17:31:58 +0000
Message-ID: <305146.c2411855246@nixpkgs.nixlore.dev>
In-Reply-To: <305146@nixpkgs.nixlore.dev>
References: <305146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305146#issuecomment-2411855246
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Below is the LLVM (official) support table for GHC.

| GHC Version | supports LLVM 12 | LLVM 13 | LLVM 14 | LLVM 15 | Bootstrappable by |
|--------------------|----------------------------|-------------|---------------|-------------|----------------------------|
| 8.10.7 | ✅ | ❎ | ❎ |❎ | GHC == 8.10.7 |
| 9.0.2 | ✅ |❎ | ❎ |❎ | GHC == 8.10.7 |
| 9.2.4-9.2.8 | ✅ |❎ | ❎ |❎ | GHC < 9.2 |
| 9.4.5-9.4.8 | ✅ | ✅ | ✅ |❎ | GHC < 9.2 (!) |
| 9.6.3-9.6.6 | ✅ | ✅ | ✅ | ✅ | GHC >= 9.2 && < 9.6 (we use 9.2) |
| 9.8.1-9.8.2 | ✅ | ✅ | ✅ | ✅ |  (we use 9.6) |
| 9.10.1 | ✅ | ✅ | ✅ | ✅ | … |

Looks like GHC 9.12.1 will support LLVM 18.
