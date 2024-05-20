From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wideriver: init at 1.1.0
Date: Mon, 20 May 2024 21:00:36 +0000
Message-ID: <311935.rc1607282202@nixpkgs.nixlore.dev>
In-Reply-To: <311935.patch.4697088fc0c3@nixpkgs.nixlore.dev>
References: <311935@nixpkgs.nixlore.dev> <311935.patch.4697088fc0c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311935#discussion_r1607282202
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wideriver/package.nix b/pkgs/by-name/wi/wideriver/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "alex-courtis";
> +    repo = "wideriver";
> +    rev = version;
> +    sha256 = "sha256-Jn3DfflDlMSZMlSRBfzQeEUKgYLctd/PiQRWH8uwtlU=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  buildInputs = [
```
See https://github.com/NixOS/nixpkgs/pull/311935#discussion_r1607278796
