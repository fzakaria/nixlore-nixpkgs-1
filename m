From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aphorme: init at 0.1.19
Date: Sat, 20 Apr 2024 22:53:37 +0000
Message-ID: <304603.rc1573452730@nixpkgs.nixlore.dev>
In-Reply-To: <304603.patch.b81e02613c57@nixpkgs.nixlore.dev>
References: <304603@nixpkgs.nixlore.dev> <304603.patch.b81e02613c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304603#discussion_r1573452730
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/aphorme/package.nix b/pkgs/by-name/ap/aphorme/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  passthru.tests.version = testers.testVersion {
> +    package = aphorme;
> +    command = "aphorme --version";
> +    version = "aphorme ${version}";
> +  };
> +
> +  meta = with lib; {
> +    description = "A program launcher for window managers written in rust";

```suggestion
    description = "A program launcher for window managers, written in Rust";
```
