From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdhtml: init at 0.2.2
Date: Thu, 19 Oct 2023 20:57:30 +0000
Message-ID: <261671.rc1366102694@nixpkgs.nixlore.dev>
In-Reply-To: <261671.patch.3c85721e8696@nixpkgs.nixlore.dev>
References: <261671@nixpkgs.nixlore.dev> <261671.patch.3c85721e8696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261671#discussion_r1366102694
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdhtml/default.nix b/pkgs/tools/text/mdhtml/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "0.2.2";
> +
> +  src = fetchFromGitea
> +    {
> +      domain = "codeberg.org";
> +      owner = "Tomkoid";
> +      repo = pname;
> +      rev = "${version}";

```suggestion
      rev = version;
```
