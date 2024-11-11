From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playit: init at 0.15.26
Date: Mon, 11 Nov 2024 03:23:58 +0000
Message-ID: <294103.rc1835909299@nixpkgs.nixlore.dev>
In-Reply-To: <294103.patch.2dc5b3f3b60d@nixpkgs.nixlore.dev>
References: <294103@nixpkgs.nixlore.dev> <294103.patch.2dc5b3f3b60d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294103#discussion_r1835909299
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playit/package.nix b/pkgs/by-name/pl/playit/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Global proxy to run an online game server";
> +    homepage = "https://github.com/playit-cloud/playit-agent";
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ iogamaster ];
> +    mainProgram = "playit-cli";

```suggestion
  meta = {
    description = "Global proxy to run an online game server";
    homepage = "https://github.com/playit-cloud/playit-agent";
    license = lib.licenses.bsd2;
    maintainers = with lib.maintainers; [ iogamaster ];
    mainProgram = "playit-cli";
```
