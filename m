From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binwalk: add missing dependencies & versionCheckHook
Date: Tue, 14 Jan 2025 07:47:49 +0000
Message-ID: <373404.c2589233016@nixpkgs.nixlore.dev>
In-Reply-To: <373404@nixpkgs.nixlore.dev>
References: <373404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373404#issuecomment-2589233016
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Technically we just switched to vendoring and we probably copied the lockfile before from upstream but nit picks.

Do we upload the lockfiles into nixpkgs now? since I still saw packages removing them and using useFetchCargoVendor, or I'm not sure I quite understand the sentence correctly.
