From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qpakman: init at unstable-2024-03-07
Date: Sat, 06 Apr 2024 01:25:38 +0000
Message-ID: <301876.rc1554473770@nixpkgs.nixlore.dev>
In-Reply-To: <301876.patch.1a4ea448cc7b@nixpkgs.nixlore.dev>
References: <301876@nixpkgs.nixlore.dev> <301876.patch.1a4ea448cc7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301876#discussion_r1554473770
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qp/qpakman/package.nix b/pkgs/by-name/qp/qpakman/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "qpakman";
> +  version = "unstable-2024-03-07";
> +
> +  src = fetchFromGitHub {
> +    owner = "fhomolka";
> +    repo = "qpakman";
> +    rev = "5a76df23c11f4da619448c60a1a2ba35c316ec2b";
> +    sha256 = "sha256-DzP1PTzXRn8mKnPzMpxXnN9ZvFPMWWuVedll+FjFcj4=";

```suggestion
    hash = "sha256-DzP1PTzXRn8mKnPzMpxXnN9ZvFPMWWuVedll+FjFcj4=";
```
Not sure if there's an official guideline but `hash` seems preferred to `sha256` these days.
