From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traccar: init at 6.5
Date: Thu, 28 Nov 2024 07:29:32 +0000
Message-ID: <354732.rc1861637544@nixpkgs.nixlore.dev>
In-Reply-To: <354732.patch.9293bc7d55ae@nixpkgs.nixlore.dev>
References: <354732@nixpkgs.nixlore.dev> <354732.patch.9293bc7d55ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354732#discussion_r1861637544
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/traccar/package.nix b/pkgs/by-name/tr/traccar/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Open source GPS tracking system";
> +    homepage = "https://www.traccar.org/";
> +    sourceProvenance = with sourceTypes; [ binaryBytecode ];
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ frederictobiasc ];

```suggestion
    maintainers = with maintainers; [ frederictobiasc ];
    mainProgram = "traccar";
```
