From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udev-block-notify: init at 0.7.11
Date: Fri, 26 Jul 2024 03:30:25 +0000
Message-ID: <327891.rc1692443409@nixpkgs.nixlore.dev>
In-Reply-To: <327891.patch.9ac50cec5033@nixpkgs.nixlore.dev>
References: <327891@nixpkgs.nixlore.dev> <327891.patch.9ac50cec5033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327891#discussion_r1692443409
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udev-block-notify/package.nix b/pkgs/by-name/ud/udev-block-notify/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/eworm-de/udev-block-notify";
> +    description = "Notify about udev block events";
> +    mainProgram = "udev-block-notify";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ danbulant ];
> +  };
> +}

```suggestion
})
```
