From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-dyndns: 4.1 -> 5.0
Date: Mon, 21 Oct 2024 23:43:56 +0000
Message-ID: <349990.rc1809663973@nixpkgs.nixlore.dev>
In-Reply-To: <349990.patch.f90bad19d57e@nixpkgs.nixlore.dev>
References: <349990@nixpkgs.nixlore.dev> <349990.patch.f90bad19d57e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349990#discussion_r1809663973
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cloudflare-dyndns/default.nix b/pkgs/applications/networking/cloudflare-dyndns/default.nix
> @@ -1,19 +1,19 @@
> [...]
>      owner = "kissgyorgy";
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-6Q5fpJ+HuQ+hc3xTtB5tR43pn9WZ0nZZR723iLAkpis=";
> +    hash = "sha256-tI6qdNxIMEuAR+BcqsRi2EBXTQnfdDLKW7Y+fbcmlao=";
>    };
>  
>    nativeBuildInputs = with python3.pkgs; [

```suggestion
  build-system = with python3.pkgs; [
```
