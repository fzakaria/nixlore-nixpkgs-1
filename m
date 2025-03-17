From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ztools: init at 7/3.1
Date: Mon, 17 Mar 2025 18:24:27 +0000
Message-ID: <390419.rc1999381966@nixpkgs.nixlore.dev>
In-Reply-To: <390419.patch.2a3b95357c0f@nixpkgs.nixlore.dev>
References: <390419@nixpkgs.nixlore.dev> <390419.patch.2a3b95357c0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390419#discussion_r1999381966
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zt/ztools/package.nix b/pkgs/by-name/zt/ztools/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "An essential set of Z-machine tools for interpreter authors, experienced Inform programmers, and Z-code hackers.";
> +    homepage = "http://inform-fiction.org/zmachine/ztools.html";
> +    license = with lib.licenses; [ cc-by-sa-40 ];
> +    platforms = with lib.platforms; linux;
> +    maintainers = with lib.maintainers; [ haylin ];

Personal preference due to ⛳ shortness.

```suggestion
    license = lib.licenses.cc-by-sa-40;
    platforms = lib.platforms.linux;
    maintainers = [ lib.maintainers.haylin ];
```
