From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cpufrequtils
Date: Sun, 06 Oct 2024 19:58:15 +0000
Message-ID: <346792.c2395564523@nixpkgs.nixlore.dev>
In-Reply-To: <346792@nixpkgs.nixlore.dev>
References: <346792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346792#issuecomment-2395564523
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe issue with using `fetchurl` instead of `fetchzip` and they recreated tarballs with same content but different compressed value?
