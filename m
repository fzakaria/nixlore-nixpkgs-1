From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nchat:_3.67_=E2=86=92_4.86?=
Date: Sat, 08 Jun 2024 18:59:32 +0000
Message-ID: <318096.rc1632090666@nixpkgs.nixlore.dev>
In-Reply-To: <318096.patch.90beba850d28@nixpkgs.nixlore.dev>
References: <318096@nixpkgs.nixlore.dev> <318096.patch.90beba850d28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318096#discussion_r1632090666
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nc/nchat/package.nix b/pkgs/by-name/nc/nchat/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  nativeBuildInputs = with pkgs; [
> +    cmake
> +    gperf
> +  ];
> +
> +  buildInputs =
> +    with pkgs;
> +    [

```suggestion
  buildInputs = [
```
