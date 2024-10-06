From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gokey: 0.1.2-unstable-2023-11-16 -> 0.1.3
Date: Sun, 06 Oct 2024 13:46:53 +0000
Message-ID: <346749.rc1789094526@nixpkgs.nixlore.dev>
In-Reply-To: <346749.rc1789093129@nixpkgs.nixlore.dev>
References: <346749@nixpkgs.nixlore.dev> <346749.rc1789093129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346749#discussion_r1789094526
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gokey/package.nix b/pkgs/by-name/go/gokey/package.nix
> @@ -1,16 +1,18 @@
> [...]
> +  patches = [ ./version.patch ];
>  
>    src = fetchFromGitHub {
>      owner = "cloudflare";
>      repo = "gokey";
> -    rev = "26fcef24d123e0eaf7b92224e6880f529f94aa9f";
> -    hash = "sha256-nt4fO8NKYfRkpoC1z8zDrEZC7+fo6sU/ZOHCMHIAT58=";
> +    rev = "refs/tags/${version}";

Hmm... weird, it did build for me even without the `v`, but it's added now.
