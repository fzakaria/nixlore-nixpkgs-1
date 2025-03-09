From: "doggobit0" <doggobit0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: efivar
Date: Sun, 09 Mar 2025 00:41:26 +0000
Message-ID: <388309.c2708589666@nixpkgs.nixlore.dev>
In-Reply-To: <388309@nixpkgs.nixlore.dev>
References: <388309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388309#issuecomment-2708589666
X-GitHub-Login: doggobit0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that this affects cross-compilation to 32-bit in general: https://github.com/rhboot/efivar/issues/270

EDIT: Upon looking into it, I don't think that the package itself is at fault, as there have been no changes to the file for 3 years: https://github.com/rhboot/efivar/commits/main/src/esl-iter.c

I'm wondering whether it's because this package was not included into 24.04 to begin with. But I'm not sure where to check.
