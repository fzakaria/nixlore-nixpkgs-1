From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dashy-ui: init at 3.1.1-unstable-2024-07-14
Date: Sat, 09 Nov 2024 05:11:20 +0000
Message-ID: <349149.rc1835278928@nixpkgs.nixlore.dev>
In-Reply-To: <349149.patch.7f76ced7336f@nixpkgs.nixlore.dev>
References: <349149@nixpkgs.nixlore.dev> <349149.patch.7f76ced7336f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349149#discussion_r1835278928
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dashy.nix b/nixos/modules/services/web-apps/dashy.nix
> @@ -0,0 +1,165 @@
> [...]
> +        Note that the full configuration will be written to the nix store as world readable, which may include secrets such as [password hashes](https://dashy.to/docs/configuring#appconfigauthusers-optional).
> +
> +        To add files such as icons or backgrounds, you can reference them in line such as
> +        ```nix
> +        icon = "$\{./icon.png}";
> +        ```
> +        This will add the file to the nix store upon build, referencing it by file path as expected by Dashy.
> +

```suggestion
```
