From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxtx-clipper: init at unstable-2024-02-17
Date: Sat, 03 Aug 2024 15:12:56 +0000
Message-ID: <324571.rc1702804441@nixpkgs.nixlore.dev>
In-Reply-To: <324571.patch.b578a04cbf21@nixpkgs.nixlore.dev>
References: <324571@nixpkgs.nixlore.dev> <324571.patch.b578a04cbf21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324571#discussion_r1702804441
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/proxtx-clipper/default.nix b/pkgs/applications/audio/proxtx-clipper/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +
> +  #Change the binary name to from clipper to proxtx-clipper
> +  postInstall = ''
> +    mv $out/bin/clipper $out/bin/proxtx-clipper
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```

Better to avoid `with lib`
