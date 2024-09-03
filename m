From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beon: init at 2024-02-26
Date: Tue, 03 Sep 2024 04:06:56 +0000
Message-ID: <337890.rc1741399625@nixpkgs.nixlore.dev>
In-Reply-To: <337890.patch.f7a50a06ddf5@nixpkgs.nixlore.dev>
References: <337890@nixpkgs.nixlore.dev> <337890.patch.f7a50a06ddf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337890#discussion_r1741399625
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beon/package.nix b/pkgs/by-name/be/beon/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  version = "2024-02-26";
> +  src = fetchFromGitHub {
> +    owner = "noirblancrouge";
> +    repo = "Beon";
> +    rev = "c0379c80a3b7d01532413f43f49904b2567341ac";
> +    hash = "sha256-jBLVVykHFJamOVF6GSRnQqYixqOrw5K1oV1B3sl4Zoc=";
> +  };
> +  nativeBuildInputs = [

```suggestion
  };
  
  nativeBuildInputs = [
```
