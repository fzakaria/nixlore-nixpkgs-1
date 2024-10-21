From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnvidia-container: 1.9.0 -> 1.16.2
Date: Mon, 21 Oct 2024 16:21:06 +0000
Message-ID: <347867.rc1809124006@nixpkgs.nixlore.dev>
In-Reply-To: <347867.rc1796703939@nixpkgs.nixlore.dev>
References: <347867@nixpkgs.nixlore.dev> <347867.rc1796703939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347867#discussion_r1809124006
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnvidia-container/fix-library-resolving.patch b/pkgs/by-name/li/libnvidia-container/fix-library-resolving.patch

>  I would also advocate to not implement step 3

Oh this definitely wouldn't be implement here, it's a much larger scale effort.

>  not cause any impurities on either system

I think for libcuda.so on non-NixOS we do want an impurity, but let's merge this PR regardless and address failures as they come
