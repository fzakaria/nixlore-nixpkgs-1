From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ufetch: init at 0.3
Date: Mon, 11 Dec 2023 20:18:47 +0000
Message-ID: <266274.rc1423079406@nixpkgs.nixlore.dev>
In-Reply-To: <266274.patch.5177bf330e11@nixpkgs.nixlore.dev>
References: <266274@nixpkgs.nixlore.dev> <266274.patch.5177bf330e11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266274#discussion_r1423079406
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uf/ufetch/package.nix b/pkgs/by-name/uf/ufetch/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Tiny system info for Unix-like operating systems";
> +    homepage = "https://gitlab.com/jschx/ufetch";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +    mainProgram = pname;

```suggestion
    mainProgram = "ufetch";
```
