From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oink-solver: init at 1.0.0
Date: Sun, 03 Nov 2024 13:19:00 +0000
Message-ID: <345703.rc1826981052@nixpkgs.nixlore.dev>
In-Reply-To: <345703.patch.7635b05fc1f9@nixpkgs.nixlore.dev>
References: <345703@nixpkgs.nixlore.dev> <345703.patch.7635b05fc1f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345703#discussion_r1826981052
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lace/package.nix b/pkgs/by-name/la/lace/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with lib; {
> +    description = "Implementation of work-stealing in C";
> +    homepage = "https://github.com/trolando/lace";
> +    maintainers = [ maintainers.mgttlinger ];
> +    license = licenses.asl20;
> +    platforms = platforms.all;

```suggestion
  meta = {
    description = "Implementation of work-stealing in C";
    homepage = "https://github.com/trolando/lace";
    maintainers = [ lib.maintainers.mgttlinger ];
    license = lib.licenses.asl20;
    platforms = lib.platforms.all;
```
