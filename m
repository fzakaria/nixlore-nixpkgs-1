From: "kiria-moe" <kiria-moe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trojan-go: fix functionalities
Date: Tue, 01 Apr 2025 12:24:02 +0000
Message-ID: <395140.rc2022750617@nixpkgs.nixlore.dev>
In-Reply-To: <395140.rc2022637381@nixpkgs.nixlore.dev>
References: <395140@nixpkgs.nixlore.dev> <395140.rc2022637381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395140#discussion_r2022750617
X-GitHub-Login: kiria-moe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trojan-go/package.nix b/pkgs/by-name/tr/trojan-go/package.nix
> @@ -19,6 +19,20 @@ buildGoModule rec {
>  
>    vendorHash = "sha256-c6H/8/dmCWasFKVR15U/kty4AzQAqmiL/VLKrPtH+s4=";
>  
> +  ldflags = [
> +    "-X github.com/p4gefau1t/trojan-go/constant.Version=v${version}"
> +    "-X github.com/p4gefau1t/trojan-go/constant.Commit=fd344b2d01c91922d8e636d400ab17bafe078d85"

I did it using leaveDotGit and commitIdFromGitRepo.
