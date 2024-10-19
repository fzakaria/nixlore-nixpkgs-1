From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskflow: init at 1.17.1
Date: Sat, 19 Oct 2024 11:36:16 +0000
Message-ID: <346698.rc1807297606@nixpkgs.nixlore.dev>
In-Reply-To: <346698.patch.94e32390e75e@nixpkgs.nixlore.dev>
References: <346698@nixpkgs.nixlore.dev> <346698.patch.94e32390e75e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346698#discussion_r1807297606
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deskflow/package.nix b/pkgs/by-name/de/deskflow/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    substituteInPlace $out/share/applications/deskflow.desktop \
> +        --replace-fail "Path=/usr/bin" "Path=$out/bin" \
> +        --replace-fail "Exec=/usr/bin/deskflow" "Exec=deskflow"
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/deskflow/deskflow";
> +    description = "Deskflow lets you share one mouse and keyboard between multiple computers on Windows, macOS and Linux";

```suggestion
    description = "Share one mouse and keyboard between multiple computers on Windows, macOS and Linux";
```
