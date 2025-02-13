From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ipylab: init at 1.0.0
Date: Thu, 13 Feb 2025 18:26:57 +0000
Message-ID: <381707.rc1955024227@nixpkgs.nixlore.dev>
In-Reply-To: <381707.patch.e1430b00098d@nixpkgs.nixlore.dev>
References: <381707@nixpkgs.nixlore.dev> <381707.patch.e1430b00098d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381707#discussion_r1955024227
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipylab/default.nix b/pkgs/development/python-modules/ipylab/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  meta = {
> +    description = "Control JupyterLab from Python notebooks.";
> +    homepage = "https://github.com/jtpio/ipylab";
> +    changelog = "https://github.com/jtpio/ipylab/releases/tag/v${version}";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ flokli ];
> +    badPlatform = [

```suggestion
    badPlatforms = [
```
Sorry, I missed the `s` in my original message.
