From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.dreame-vacuum: init at 1.0.4, python312Packages.py-mini-racer: init at 0.6.0
Date: Mon, 13 Jan 2025 12:41:43 +0000
Message-ID: <356473.rc1913133435@nixpkgs.nixlore.dev>
In-Reply-To: <356473.patch.e251436f3637@nixpkgs.nixlore.dev>
References: <356473@nixpkgs.nixlore.dev> <356473.patch.e251436f3637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356473#discussion_r1913133435
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/dreame-vacuum/package.nix b/pkgs/servers/home-assistant/custom-components/dreame-vacuum/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    inherit owner;
> +    repo = "dreame-vacuum";
> +    rev = "v${version}";
> +    hash = "sha256-LeKD2dIeC/TsOl3Q2TLFQy7RjzbRwYmvKUUm3JVsz8E=";
> +  };
> +
> +  propagatedBuildInputs = with python312Packages; [

```suggestion
  dependencies = [
```
