From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonar-scanner-cli: 4.7.0.2747 -> 6.2.1.4610
Date: Sat, 26 Oct 2024 19:36:04 +0000
Message-ID: <329764.rc1817917616@nixpkgs.nixlore.dev>
In-Reply-To: <329764.rc1760021254@nixpkgs.nixlore.dev>
References: <329764@nixpkgs.nixlore.dev> <329764.rc1760021254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329764#discussion_r1817917616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonar-scanner-cli/package.nix b/pkgs/by-name/so/sonar-scanner-cli/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  mvnHash = "sha256-IKwpTUEE+WHl4WLkxyGvBmHo5tF9dvhkFobIZ8VAtv4=";
> +
> +  mvnParameters = "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z";
> +
> +  nativeBuildInputs = [
> +    coreutils
> +    libarchive

Good to know. It is totally fine to use it here but a short little comment could clear this up.

```suggestion
    libarchive # for bsdtar
```
