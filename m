From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opnborg: init at 0.1.2
Date: Sat, 19 Oct 2024 09:44:58 +0000
Message-ID: <349726.rc1807271701@nixpkgs.nixlore.dev>
In-Reply-To: <349726.patch.2b591c18e82b@nixpkgs.nixlore.dev>
References: <349726@nixpkgs.nixlore.dev> <349726.patch.2b591c18e82b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349726#discussion_r1807271701
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opnborg/package.nix b/pkgs/by-name/op/opnborg/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  vendorHash = "sha256-REXJryUcu+/AdVx1aK0nJ98Wq/EdhrZqL24kC1wK6mc=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
