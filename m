From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ddns-updater: init at 2.6.0
Date: Thu, 22 Feb 2024 20:22:35 +0000
Message-ID: <284822.rc1499893711@nixpkgs.nixlore.dev>
In-Reply-To: <284822.patch.c12078dfa0d9@nixpkgs.nixlore.dev>
References: <284822@nixpkgs.nixlore.dev> <284822.patch.c12078dfa0d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284822#discussion_r1499893711
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dd/ddns-updater/package.nix b/pkgs/by-name/dd/ddns-updater/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Container to update DNS records periodically with WebUI for many DNS providers";
> +    homepage = "https://github.com/qdm12/ddns-updater";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ delliott ];
> +    mainProgram = "ddns-updater";
> +    platforms = platforms.unix;

```suggestion
```
that's the default for buildGoModule
