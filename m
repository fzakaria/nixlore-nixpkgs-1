From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cider-2: init at 2.5.0
Date: Sun, 27 Oct 2024 06:14:28 +0000
Message-ID: <347363.rc1817990347@nixpkgs.nixlore.dev>
In-Reply-To: <347363.patch.91821f61e5de@nixpkgs.nixlore.dev>
References: <347363@nixpkgs.nixlore.dev> <347363.patch.91821f61e5de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347363#discussion_r1817990347
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cider-2/package.nix b/pkgs/by-name/ci/cider-2/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Cider is a powerful music player that allows you listen to your favorite tracks with style";
> +    homepage = "https://cider.sh";
> +    license = licenses.unfree;
> +    mainProgram = pname;
> +    maintainers = [ maintainers.itsvic-dev ];
> +    platforms = [ "x86_64-linux" ];

```suggestion
  meta = {
    description = "Powerful music player that allows you listen to your favorite tracks with style";
    homepage = "https://cider.sh";
    license = lib.licenses.unfree;
    mainProgram = "cider-2";
    maintainers = with lib.maintainers; [ itsvic-dev ];
    platforms = [ "x86_64-linux" ];
```
