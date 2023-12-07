From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utf8cpp_4: init at 4.0.2
Date: Thu, 07 Dec 2023 02:28:32 +0000
Message-ID: <269374.rc1418232750@nixpkgs.nixlore.dev>
In-Reply-To: <269374.patch.0fec8443d1ea@nixpkgs.nixlore.dev>
References: <269374@nixpkgs.nixlore.dev> <269374.patch.0fec8443d1ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269374#discussion_r1418232750
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/utf8cpp/4.nix b/pkgs/development/libraries/utf8cpp/4.nix
> @@ -0,0 +1,25 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/nemtrif/utfcpp";
> +    changelog = "https://github.com/nemtrif/utfcpp/releases/tag/v${version}";
> +    description = "UTF-8 with C++ in a Portable Way";
> +    license = licenses.boost;
> +    maintainers = with maintainers; [ jobojeha ];

```suggestion
    maintainers = with maintainers; [ aaronjheng ];
```
