From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: efivar
Date: Mon, 05 Oct 2026 12:50:32 +0000
Message-ID: <388309.c5994795483@nixpkgs.nixlore.dev>
In-Reply-To: <388309@nixpkgs.nixlore.dev>
References: <388309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388309#issuecomment-5994795483
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Like, why would we even default to having efivar with aarch64? How many aarch64 systems use UEFI in practice?

Many! [U-Boot's own docs](https://docs.u-boot-project.org/en/stable/develop/uefi/uefi.html) say "[UEFI] has become the default for booting on AArch64 and x86 systems."
