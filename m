From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] topiary: 0.3.0 -> 0.5.1
Date: Sat, 21 Dec 2024 13:52:31 +0000
Message-ID: <359145.rc1894633072@nixpkgs.nixlore.dev>
In-Reply-To: <359145.patch.e2f871cc5b3b@nixpkgs.nixlore.dev>
References: <359145@nixpkgs.nixlore.dev> <359145.patch.e2f871cc5b3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359145#discussion_r1894633072
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/topiary/package.nix b/pkgs/by-name/to/topiary/package.nix
> @@ -1,53 +1,86 @@
> [...]
> +  meta = {
>      description = "Uniform formatter for simple languages, as part of the Tree-sitter ecosystem";
>      mainProgram = "topiary";
>      homepage = "https://github.com/tweag/topiary";
> -    changelog = "https://github.com/tweag/topiary/blob/${src.rev}/CHANGELOG.md";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ figsoda ];
> +    changelog = "https://github.com/tweag/topiary/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/tweag/topiary/releases/tag/${src.tag}";
```
