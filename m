From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lubelogger: init at 1.2.1
Date: Sun, 28 Jan 2024 22:39:34 +0000
Message-ID: <283610.rc1468952027@nixpkgs.nixlore.dev>
In-Reply-To: <283610.r1847644628@nixpkgs.nixlore.dev>
References: <283610@nixpkgs.nixlore.dev> <283610.r1847644628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283610#discussion_r1468952027
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lubelog/package.nix b/pkgs/by-name/lu/lubelog/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  meta = with lib; {
> +    description = "Vehicle Service Records and Maintainence Tracker";
> +    longDescription = ''
> +    '';
> +    homepage = "https://github.com/hargata/lubelog";
> +    changelog = "https://github.com/hargata/lubelog/releases/tag/v1.0.8";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.samasaur ];

```suggestion
    maintainers =  with maintainers; [ samasaur ];
```
