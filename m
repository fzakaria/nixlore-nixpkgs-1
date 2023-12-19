From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.27.8 -> 3.28.1
Date: Tue, 19 Dec 2023 13:56:40 +0000
Message-ID: <275284.rc1431438805@nixpkgs.nixlore.dev>
In-Reply-To: <275284.patch.aeb939f81f65@nixpkgs.nixlore.dev>
References: <275284@nixpkgs.nixlore.dev> <275284.patch.aeb939f81f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275284#discussion_r1431438805
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/005-remove-systemconfiguration-dep.diff b/pkgs/by-name/cm/cmake/005-remove-systemconfiguration-dep.diff
> @@ -1,10 +1,10 @@
>  diff -Naur cmake-3.27.7/Utilities/cmcurl/CMakeLists.txt cmake-3.27.7-new/Utilities/cmcurl/CMakeLists.txt
>  --- cmake-3.27.7/Utilities/cmcurl/CMakeLists.txt	2023-10-06 10:08:35.000000000 -0300

I changed the diffs manually, so it means those headers didn't change. Should I regenerate from scratch or hand written diffs are fine?
