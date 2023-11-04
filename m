From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudlog: 2.4.11 -> 2.5.0
Date: Sat, 04 Nov 2023 02:46:12 +0000
Message-ID: <265355.rc1382321955@nixpkgs.nixlore.dev>
In-Reply-To: <265355.patch.c216797586dd@nixpkgs.nixlore.dev>
References: <265355@nixpkgs.nixlore.dev> <265355.patch.c216797586dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265355#discussion_r1382321955
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/cloudlog/default.nix b/pkgs/applications/radio/cloudlog/default.nix
> @@ -8,13 +8,13 @@
> [...]
>      owner = "magicbug";
>      repo = "Cloudlog";
>      rev = version;
> -    hash = "sha256-w1QCEow0K8uzbHlyASCggw2U+1RXjPbmxd5XRSdp6yE=";
> +    hash = "sha256-4+aP+y7TNCq7zGOK3HCrl1NQOmpOHezfbL9B1vW2AUo=";
>    };
>  
>    postPath = ''

```suggestion
  postPatch = ''
```

Or is it still relevant?
