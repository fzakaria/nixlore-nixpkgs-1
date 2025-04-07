From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdl: unstable-2024-06-10 -> unstable-2025-19-03
Date: Mon, 07 Apr 2025 09:04:29 +0000
Message-ID: <395220.rc2030787708@nixpkgs.nixlore.dev>
In-Reply-To: <395220.patch.6cfef31b932d@nixpkgs.nixlore.dev>
References: <395220@nixpkgs.nixlore.dev> <395220.patch.6cfef31b932d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395220#discussion_r2030787708
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qd/qdl/package.nix b/pkgs/by-name/qd/qdl/package.nix
> @@ -11,13 +11,13 @@
>  
>  stdenv.mkDerivation {
>    pname = "qdl";
> -  version = "unstable-2024-06-10";
> +  version = "unstable-2025-19-03";

```suggestion
  version = "0-unstable-2025-03-19";
```
This is month-day, and versions must now start with a digit
