From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] homeassistant-satellite: init at 2.3.0
Date: Thu, 19 Oct 2023 10:12:33 +0000
Message-ID: <261931.rc1365258461@nixpkgs.nixlore.dev>
In-Reply-To: <261931.patch.dd3ddb7b4548@nixpkgs.nixlore.dev>
References: <261931@nixpkgs.nixlore.dev> <261931.patch.dd3ddb7b4548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261931#discussion_r1365258461
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homeassistant-satellite/package.nix b/pkgs/by-name/ho/homeassistant-satellite/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pythonImportsCheck = [ "homeassistant_satellite" ];
> +
> +  # no tests
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Streaming audio satellite for Home Assistant";
> +    homepage = "https://github.com/synesthesiam/homeassistant-satellite";

```suggestion
    homepage = "https://github.com/synesthesiam/homeassistant-satellite";
    changelog = "https://github.com/synesthesiam/homeassistant-satellite/blob/v${version}/CHANGELOG.md";
```
