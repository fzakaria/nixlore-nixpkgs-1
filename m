From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jib-cli: init at 0.13.0
Date: Tue, 01 Jul 2025 07:46:59 +0000
Message-ID: <421200.rc2176695666@nixpkgs.nixlore.dev>
In-Reply-To: <421200.patch.bc2146534ec5@nixpkgs.nixlore.dev>
References: <421200@nixpkgs.nixlore.dev> <421200.patch.bc2146534ec5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421200#discussion_r2176695666
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jib-cli/package.nix b/pkgs/by-name/ji/jib-cli/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    install -m755 -t $out/bin bin/jib
> +  '';
> +
> +  meta = with lib; {
> +    description = "Container image builder for Java using Jib CLI";
> +    homepage = "https://github.com/GoogleContainerTools/jib";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [

```suggestion
    maintainers = with lib.maintainers; [
```
