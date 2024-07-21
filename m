From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ngrok: 3.10.1 -> 3.13.0
Date: Sun, 21 Jul 2024 17:59:53 +0000
Message-ID: <328897.rc1685786839@nixpkgs.nixlore.dev>
In-Reply-To: <328897.patch.e1215123444a@nixpkgs.nixlore.dev>
References: <328897@nixpkgs.nixlore.dev> <328897.patch.e1215123444a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328897#discussion_r1685786839
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ng/ngrok/package.nix b/pkgs/by-name/ng/ngrok/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  # Stripping causes SEGFAULT on x86_64-darwin
> +  dontStrip = true;
> +
> +  meta = {
> +    description = "Allows you to expose a web server running on your local machine to the internet";
> +    homepage = "https://ngrok.com/";
> +    dowloadPage = "https://ngrok.com/download";

```suggestion
    downloadPage = "https://ngrok.com/download";
```
*typo
