From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smtp4dev: init at 3.3.4
Date: Wed, 21 Aug 2024 09:50:42 +0000
Message-ID: <301010.rc1724772318@nixpkgs.nixlore.dev>
In-Reply-To: <301010.patch.eacaf543eabf@nixpkgs.nixlore.dev>
References: <301010@nixpkgs.nixlore.dev> <301010.patch.eacaf543eabf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301010#discussion_r1724772318
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smtp4dev/package.nix b/pkgs/by-name/sm/smtp4dev/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "The fake smtp email server for development and testing";
> +    homepage = "https://github.com/rnwood/smtp4dev";
> +    license = licenses.bsd3;
> +    mainProgram = "smtp4dev";
> +    maintainers = with maintainers; [ rucadi jchw ];
> +    platforms = platforms.unix;

```suggestion
  meta = {
    description = "Fake smtp email server for development and testing";
    homepage = "https://github.com/rnwood/smtp4dev";
    license = lib.licenses.bsd3;
    mainProgram = "smtp4dev";
    maintainers = with lib.maintainers; [ rucadi jchw ];
    platforms = lib.platforms.unix;
```
