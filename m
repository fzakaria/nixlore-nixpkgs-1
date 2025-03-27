From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opkssh: init at 0.3.0
Date: Thu, 27 Mar 2025 15:45:39 +0000
Message-ID: <393448.rc2016982370@nixpkgs.nixlore.dev>
In-Reply-To: <393448.patch.87abb89f9cfb@nixpkgs.nixlore.dev>
References: <393448@nixpkgs.nixlore.dev> <393448.patch.87abb89f9cfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393448#discussion_r2016982370
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opkssh/package.nix b/pkgs/by-name/op/opkssh/package.nix
> @@ -0,0 +1,43 @@
> +{
> +  # arguments not lexicographically sorted because `lib` conventionally apppears first

```suggestion
```
No need to leave this.
