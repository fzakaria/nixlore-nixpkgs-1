From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_nixVersions.nix=5F2=5F24:_2.24.5_=E2=86=92_2.24?= =?utf-8?q?.6,_nixVersions.latest:_nix=5F2=5F23_=E2=86=92_nix=5F2=5F24?=
Date: Tue, 10 Sep 2024 14:58:13 +0000
Message-ID: <341007.rc1752152668@nixpkgs.nixlore.dev>
In-Reply-To: <341007.rc1752133829@nixpkgs.nixlore.dev>
References: <341007@nixpkgs.nixlore.dev> <341007.rc1752133829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341007#discussion_r1752152668
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -197,22 +197,20 @@ in lib.makeExtensible (self: ({
> [...]
>        repo = "nix";
> -      rev = "cfe66dbec325d5dcb601b642bd9c149ae1353147";
> -      hash = "sha256-1hqjl4br3MRK1pkzDrhBSxKUhdfQ/P4b5KbLfGua64g=";
> +      rev = "9c0e96884355aab65b1879feeb81c5fea1719ab0";
> +      hash = "sha256-1d0YwZPZ7Ygr22Dw1rBhgPDSlf24dhowKBf6QeyhSKg=";
>      };
>      self_attribute_name = "git";
> +    # TODO: upstream this

Yeah, because they still only run CI for `aarch64-darwin` and the `x86_64-darwin` build keeps breaking as a result. It’s probably an SDK version difference, so 25.05 will fix it. Though relying on implicit imports is gross anyway.
