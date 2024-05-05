From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fasole: init at 1.2.3
Date: Sun, 05 May 2024 20:26:04 +0000
Message-ID: <309366.rc1590404070@nixpkgs.nixlore.dev>
In-Reply-To: <309366.patch.80d00f1152c5@nixpkgs.nixlore.dev>
References: <309366@nixpkgs.nixlore.dev> <309366.patch.80d00f1152c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309366#discussion_r1590404070
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fasole/package.nix b/pkgs/by-name/fa/fasole/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +    repo = "fasole";
> +    rev = "v${version}";
> +    hash = "sha256-qcCJgz/YXfd8+9ST1U4YFxLLd25D8HrfZzsDGpKgCdM=";
> +  };
> +
> +  vendorHash = "sha256-V5jqsNy4Pu1AKikIZqEXERdggwBe3gXKMJVmgivVT6A=";
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
