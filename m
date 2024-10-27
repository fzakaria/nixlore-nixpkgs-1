From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skeditor: init at 2.8.1
Date: Sun, 27 Oct 2024 09:31:40 +0000
Message-ID: <351582.rc1818022427@nixpkgs.nixlore.dev>
In-Reply-To: <351582.patch.c92e591bdad2@nixpkgs.nixlore.dev>
References: <351582@nixpkgs.nixlore.dev> <351582.patch.c92e591bdad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351582#discussion_r1818022427
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skeditor/package.nix b/pkgs/by-name/sk/skeditor/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +}:
> +buildDotnetModule rec {
> +  pname = "skeditor";
> +  version = "2.8.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "skeditorteam";
> +    repo = pname;

```suggestion
    repo = "skeditor";
```
