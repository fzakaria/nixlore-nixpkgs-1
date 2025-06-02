From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighthouse: 6.0.1 -> 7.0.1
Date: Mon, 02 Jun 2025 09:10:25 +0000
Message-ID: <402444.rc2120520550@nixpkgs.nixlore.dev>
In-Reply-To: <402444.patch.93d6b1f5601c@nixpkgs.nixlore.dev>
References: <402444@nixpkgs.nixlore.dev> <402444.patch.93d6b1f5601c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402444#discussion_r2120520550
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lighthouse/package.nix b/pkgs/by-name/li/lighthouse/package.nix
> @@ -17,24 +17,25 @@
> [...]
>    depositContractSpecVersion = "0.12.1";
> +  # lighthouse/common/deposit_contract/build.rs, `UNSAFE_TAG`
>    testnetDepositContractSpecVersion = "0.9.2.1";
>  
>    src = fetchFromGitHub {
>      owner = "sigp";
>      repo = "lighthouse";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
