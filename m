From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sshified: init at 1.2.1
Date: Sun, 27 Oct 2024 07:54:10 +0000
Message-ID: <351532.rc1818004497@nixpkgs.nixlore.dev>
In-Reply-To: <351532.patch.af9e3bb5abf3@nixpkgs.nixlore.dev>
References: <351532@nixpkgs.nixlore.dev> <351532.patch.af9e3bb5abf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351532#discussion_r1818004497
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sshified/package.nix b/pkgs/by-name/ss/sshified/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    "-X main.Version=${version}"
> +  ];
> +
> +  subPackages = [ "." ];
> +
> +  meta = {
> +    description = "Proxy HTTP requests through SSH";
> +    homepage = "https://github.com/hoffie/sshified";

```suggestion
    homepage = "https://github.com/hoffie/sshified";
    changelog = "https://github.com/hoffie/sshified/blob/v${version}/CHANGELOG.md";
```
