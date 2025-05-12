From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autobase: init at 7.7.0
Date: Mon, 12 May 2025 16:11:42 +0000
Message-ID: <403638.rc2085020195@nixpkgs.nixlore.dev>
In-Reply-To: <403638.patch.d5ecbe5676c2@nixpkgs.nixlore.dev>
References: <403638@nixpkgs.nixlore.dev> <403638.patch.d5ecbe5676c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403638#discussion_r2085020195
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autobase/package.nix b/pkgs/by-name/au/autobase/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  meta = {
> +    description = "Concise multiwriter for data structures with Hypercore";
> +    homepage = "https://github.com/holepunchto/autobase";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ];
> +    teams = with lib.teams; [ ngi ];
> +    mainProgram = "autobase";

This is a library and doesn't have an executable

```suggestion
```
