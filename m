From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Unbreak tts
Date: Sat, 21 Dec 2024 09:32:17 +0000
Message-ID: <366756.rc1894591865@nixpkgs.nixlore.dev>
In-Reply-To: <366756.patch.8a09298593bc@nixpkgs.nixlore.dev>
References: <366756@nixpkgs.nixlore.dev> <366756.patch.8a09298593bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366756#discussion_r1894591865
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/monotonic-alignment-search/default.nix b/pkgs/development/python-modules/monotonic-alignment-search/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  pytestFlagsArray = [ "tests" ];
> +
> +  pythonImportsCheck = [ "monotonic_alignment_search" ];
> +
> +  meta = {
> +    homepage = "https://github.com/eginhard/monotonic_alignment_search";
> +    description = "Monotonically align text and speech ";

```suggestion
    description = "Monotonically align text and speech";
```
