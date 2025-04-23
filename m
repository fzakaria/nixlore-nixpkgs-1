From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchYarnBerryDeps: init
Date: Wed, 23 Apr 2025 13:08:32 +0000
Message-ID: <399404.rc2056018144@nixpkgs.nixlore.dev>
In-Reply-To: <399404.patch.208d7865152c@nixpkgs.nixlore.dev>
References: <399404@nixpkgs.nixlore.dev> <399404.patch.208d7865152c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399404#discussion_r2056018144
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix b/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://cyberchaos.dev/yuka/yarn-berry-fetcher";
> +    license = licenses.mit;
> +    mainProgram = "yarn-berry-fetcher";
> +    maintainers = [
> +      maintainers.yuka
> +      maintainers.flokli

```suggestion
  meta = {
    homepage = "https://cyberchaos.dev/yuka/yarn-berry-fetcher";
    license = lib.licenses.mit;
    mainProgram = "yarn-berry-fetcher";
    maintainers = with lib.maintainers; [
      yuka
      flokli
```
