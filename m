From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] filebrowser-quantum: init at 0.7.10-beta
Date: Fri, 08 Aug 2025 05:15:33 +0000
Message-ID: <419206.rc2261953136@nixpkgs.nixlore.dev>
In-Reply-To: <419206@nixpkgs.nixlore.dev>
References: <419206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419206#discussion_r2261953136
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filebrowser-quantum/package.nix b/pkgs/by-name/fi/filebrowser-quantum/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "FileBrowser Quantum provides an easy way to access and manage your files from the web";
> +    homepage = "https://github.com/gtsteffaniak/filebrowser";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ jocimsus ];
> +    mainProgram = "filebrowser-quantum";
> +  };

```suggestion
  meta = {
    description = "Access and manage your files from the web";
    homepage = "https://github.com/gtsteffaniak/filebrowser";
    changelog = "https://github.com/gtsteffaniak/filebrowser/blob/v${version}/CHANGELOG.md";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ jocimsus ];
    mainProgram = "filebrowser-quantum";
  };
```
