From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] massdns: init at version 1.1.0
Date: Thu, 06 Jun 2024 07:42:09 +0000
Message-ID: <317046.rc1628933339@nixpkgs.nixlore.dev>
In-Reply-To: <317046.patch.9fbb1ba0c0ca@nixpkgs.nixlore.dev>
References: <317046@nixpkgs.nixlore.dev> <317046.patch.9fbb1ba0c0ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317046#discussion_r1628933339
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/massdns/package.nix b/pkgs/by-name/ma/massdns/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "A tool to do DNS resolution on large amounts of domain names";
> +    homepage = "https://github.com/blechschmidt/massdns";
> +    changelog = "https://github.com/blechschmidt/massdns/releases/tag/v${version}";
> +    license = licenses.gpl3Only;
> +    maintainers = [ maintainers.geoffreyfrogeye ];

This is so that others can easily add themselves to this list in the future.
```suggestion
    maintainers = with maintainers; [ geoffreyfrogeye ];
```
