From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chsrc: init at 0.1.9
Date: Fri, 06 Dec 2024 17:18:01 +0000
Message-ID: <362373.rc1873729786@nixpkgs.nixlore.dev>
In-Reply-To: <362373.patch.ff1502b97d89@nixpkgs.nixlore.dev>
References: <362373@nixpkgs.nixlore.dev> <362373.patch.ff1502b97d89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362373#discussion_r1873729786
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chsrc/package.nix b/pkgs/by-name/ch/chsrc/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    install -Dm 644 chsrc.info -t $out/share/info/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Change Source everywhere for every software";
> +    homepage = "https://chsrc.run/";
> +    changelog = "https://github.com/RubyMetric/chsrc/releases/tag/v${finalAttrs.version}";
> +    license = with licenses; [

```suggestion
    license = with lib.licenses; [
```
