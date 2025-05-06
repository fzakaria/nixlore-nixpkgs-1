From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brewtarget: 3.0.5 -> 4.0.17
Date: Tue, 06 May 2025 17:25:16 +0000
Message-ID: <390422.rc2075947890@nixpkgs.nixlore.dev>
In-Reply-To: <390422.patch.ed8c3cb662bc@nixpkgs.nixlore.dev>
References: <390422@nixpkgs.nixlore.dev> <390422.patch.ed8c3cb662bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390422#discussion_r2075947890
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brewtarget/package.nix b/pkgs/by-name/br/brewtarget/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  meta = with lib; {
> +    description = "Open source beer recipe creation tool";
> +    mainProgram = "brewtarget";
> +    homepage = "http://www.brewtarget.org/";
> +    license = licenses.gpl3;
> +    maintainers = [
> +      maintainers.avnik
> +      maintainers.mmahut

```suggestion
    maintainers = with lib.maintainers; [
      avnik
      mmahut
```
