From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mountpoint-s3: init at 1.3.2
Date: Thu, 11 Jan 2024 20:19:43 +0000
Message-ID: <280289.rc1449354397@nixpkgs.nixlore.dev>
In-Reply-To: <280289.patch.2c3349ccfa07@nixpkgs.nixlore.dev>
References: <280289@nixpkgs.nixlore.dev> <280289.patch.2c3349ccfa07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280289#discussion_r1449354397
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mountpoint-s3/package.nix b/pkgs/by-name/mo/mountpoint-s3/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  pname = "mountpoint-s3";
> +  version = "1.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "awslabs";
> +    repo = "mountpoint-s3";
> +    rev = "v${version}";
> +    sha256 = "sha256-FEkBzO2zQaHp7HiRHcbZD8W/TjpwgluXdks+3WXqksw=";

```suggestion
    hash = "sha256-FEkBzO2zQaHp7HiRHcbZD8W/TjpwgluXdks+3WXqksw=";
```
