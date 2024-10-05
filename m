From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fcitx5-mozc: 2.26.4220.102 -> 2.30.5544.102
Date: Sat, 05 Oct 2024 19:53:48 +0000
Message-ID: <346680.rc1788684155@nixpkgs.nixlore.dev>
In-Reply-To: <346680.rc1788656340@nixpkgs.nixlore.dev>
References: <346680@nixpkgs.nixlore.dev> <346680.rc1788656340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346680#discussion_r1788684155
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix
> @@ -1,129 +1,145 @@
> [...]
> -    maintainers = with maintainers; [ berberman govanify ];
> +    license = with licenses; [
> +      asl20 # abseil-cpp
> +      bsd3 # mozc, breakpad, gtest, gyp, japanese-usage-dictionary, protobuf
> +      mit # wil
> +      naist-2003 # IPAdic
> +      publicDomain # src/data/test/stress_test, Okinawa dictionary
> +      unicode-30 # src/data/unicode, breakpad

It's mostly from the submodules in here: https://github.com/fcitx/mozc/tree/ace314567109cbc30dc336fb27844dacff782dd9/src/third_party.

General info about the license: https://github.com/fcitx/mozc/tree/master?tab=readme-ov-file#license
