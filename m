From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ax25ms: init at unstable-2024-04-28
Date: Thu, 02 May 2024 06:27:01 +0000
Message-ID: <307520.rc1587124871@nixpkgs.nixlore.dev>
In-Reply-To: <307520.patch.822db70e70ef@nixpkgs.nixlore.dev>
References: <307520@nixpkgs.nixlore.dev> <307520.patch.822db70e70ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307520#discussion_r1587124871
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ax/ax25ms/package.nix b/pkgs/by-name/ax/ax25ms/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    set -e
> +  '';
> +
> +  meta = with lib; {
> +    description = "Set of AX.25 microservices, designed to be pluggable for any implementation";
> +    homepage = "https://github.com/ThomasHabets/ax25ms";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ matthewcroughan sarcasticadmin pkharvey ];

This change was also made by `nix run github:NixOS/nixfmt`:
```suggestion
    maintainers = with maintainers; [
      matthewcroughan
      sarcasticadmin
      pkharvey
    ];
```
