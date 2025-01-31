From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flaci: init at 0-unstable-2024-12-10
Date: Fri, 31 Jan 2025 11:52:30 +0000
Message-ID: <276142.rc1937112753@nixpkgs.nixlore.dev>
In-Reply-To: <276142.patch.1431978735c1@nixpkgs.nixlore.dev>
References: <276142@nixpkgs.nixlore.dev> <276142.patch.1431978735c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276142#discussion_r1937112753
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flaci/package.nix b/pkgs/by-name/fl/flaci/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  dontWrapGApps = true;
> +
> +  meta = with lib; {
> +    description = "Create and test formal languages with automaton and create diagrams for them";
> +    homepage = "https://flaci.com";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ annaaurora ];

```suggestion
    maintainers = with lib.maintainers; [ annaaurora ];
    mainProgram = "FLACI";
```
