From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fasole: init at 1.2.3
Date: Sun, 05 May 2024 20:25:55 +0000
Message-ID: <309366.rc1590404058@nixpkgs.nixlore.dev>
In-Reply-To: <309366.patch.80d00f1152c5@nixpkgs.nixlore.dev>
References: <309366@nixpkgs.nixlore.dev> <309366.patch.80d00f1152c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309366#discussion_r1590404058
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fasole/package.nix b/pkgs/by-name/fa/fasole/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +  vendorHash = "sha256-V5jqsNy4Pu1AKikIZqEXERdggwBe3gXKMJVmgivVT6A=";
> +
> +  meta = with lib; {
> +    description = "Minimalist's todo-list";
> +    homepage = "https://github.com/ProggerX/fasole";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ proggerx ];
> +    mainProgram = "fasole";

```suggestion
    license = lib.licenses.gpl3Only;
    mainProgram = "fasole";
    maintainers = with lib.maintainers; [ proggerx ];
```
