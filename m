From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] field-monitor: init at 49.1
Date: Sun, 30 Mar 2025 19:50:02 +0000
Message-ID: <392984.rc2020238710@nixpkgs.nixlore.dev>
In-Reply-To: <392984.patch.aaacd1509fc4@nixpkgs.nixlore.dev>
References: <392984@nixpkgs.nixlore.dev> <392984.patch.aaacd1509fc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392984#discussion_r2020238710
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/field-monitor/package.nix b/pkgs/by-name/fi/field-monitor/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "field-monitor";
> +  version = "48.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "theCapypara";
> +    repo = "field-monitor";
> +    tag = "v" + version;

```suggestion
    tag = "v${finalAttrs.version}";
```
