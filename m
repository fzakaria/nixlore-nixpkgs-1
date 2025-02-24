From: "Ghabry" <Ghabry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: liblcf
Date: Mon, 24 Feb 2025 18:29:24 +0000
Message-ID: <384603.c2679317272@nixpkgs.nixlore.dev>
In-Reply-To: <384603@nixpkgs.nixlore.dev>
References: <384603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384603#issuecomment-2679317272
X-GitHub-Login: Ghabry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EasyRPG dev here:

The issue is likely that ICU requires C++17 now and lcf 0.8 uses C++14.

btw we will release EasyRPG Player and liblcf 0.8.1 in March which fixes all the outdated lib build issues... (EDIT: Or beginning of April)
