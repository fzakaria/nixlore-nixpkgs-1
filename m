From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_29: 1.29.0+k3s1 -> 1.29.1+k3s1
Date: Fri, 09 Feb 2024 02:49:11 +0000
Message-ID: <286072.rc1483809763@nixpkgs.nixlore.dev>
In-Reply-To: <286072.patch.6e897e4a4abc@nixpkgs.nixlore.dev>
References: <286072@nixpkgs.nixlore.dev> <286072.patch.6e897e4a4abc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286072#discussion_r1483809763
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/1_29/versions.nix b/pkgs/applications/networking/cluster/k3s/1_29/versions.nix
> @@ -1,8 +1,8 @@
>  {
> -  k3sVersion = "1.29.0+k3s1";
> -  k3sCommit = "3190a5faa28d7a0d428c756d67adcab7eb11e6a5";
> -  k3sRepoSha256 = "1g75a7kz9nnv0vagzhggkw0zqigykimdwsmibgssa8vyjpg7idda";
> -  k3sVendorHash = "sha256-iHmPVjYR/ZLH9UZ5yNEApyuGQsEwtxVbQw7Pu7WrpaQ=";
> +  k3sVersion = "1.29.1+k3s1";

Latest should be [1.29.1+k3s2](https://github.com/k3s-io/k3s/releases/tag/v1.29.1%2Bk3s2).
