From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmd-wrapped: init at 0.1.1
Date: Fri, 05 Jan 2024 22:33:37 +0000
Message-ID: <278998.rc1443483421@nixpkgs.nixlore.dev>
In-Reply-To: <278998@nixpkgs.nixlore.dev>
References: <278998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278998#discussion_r1443483421
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmd-unwrapped/package.nix b/pkgs/by-name/cm/cmd-unwrapped/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  pname = "cmd-wrapped";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "YiNNx";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-9GyeJFU8wLl2kCnrwZ+j+PwCRS17NvzgSCpulhXHYqQ=";

```suggestion
    hash = "sha256-9GyeJFU8wLl2kCnrwZ+j+PwCRS17NvzgSCpulhXHYqQ=";
```
