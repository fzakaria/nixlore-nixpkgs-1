From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] angr-management: init at 9.2.130
Date: Tue, 03 Dec 2024 21:56:50 +0000
Message-ID: <360310.rc1868418400@nixpkgs.nixlore.dev>
In-Reply-To: <360310.patch.f3a69bae1ad3@nixpkgs.nixlore.dev>
References: <360310@nixpkgs.nixlore.dev> <360310.patch.f3a69bae1ad3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360310#discussion_r1868418400
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angr-management/package.nix b/pkgs/by-name/an/angr-management/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +      ++ requests.optional-dependencies.socks
> +    );
> +
> +  pythonImportsCheck = [ "angrmanagement" ];
> +
> +  meta = {
> +    description = "The official angr GUI";
> +    homepage = "https://github.com/angr/angr-management";

```suggestion
    homepage = "https://github.com/angr/angr-management";
    changelog = "https://github.com/angr/angr-management/releases/tag/v${version}";
```
