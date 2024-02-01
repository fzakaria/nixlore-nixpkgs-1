From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepfilternet: init at 0.5.6
Date: Thu, 01 Feb 2024 19:23:28 +0000
Message-ID: <276460.rc1475022528@nixpkgs.nixlore.dev>
In-Reply-To: <276460.patch.db815d5e61ec@nixpkgs.nixlore.dev>
References: <276460@nixpkgs.nixlore.dev> <276460.patch.db815d5e61ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276460#discussion_r1475022528
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deepfilternet/package.nix b/pkgs/by-name/de/deepfilternet/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    mv $out/lib/libdeep_filter_ladspa.so $out/lib/ladspa/libdeep_filter_ladspa.so
> +  '';
> +
> +  meta = {
> +    description = "Noise supression using deep filtering";
> +    homepage = "https://github.com/Rikorose/DeepFilterNet";
> +    license = with lib.licenses; [ mit asl20 ];
> +    maintainers = with lib.maintainers; [ ralismark ];

```suggestion
    maintainers = with lib.maintainers; [ ralismark ];
    changelog = "https://github.com/Rikorose/DeepFilterNet/releases/tag/${src.rev}";
```

Small improvement.
