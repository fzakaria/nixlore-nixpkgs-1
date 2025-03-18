From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [24.11] py7zr: init at 0.22.0; pyppmd: init at 1.1.1; pybcj: init at 1.0.3; multivolumefile: init at 0.2.3; inflate64: init at 1.0.1; pyzstd: init at 0.16.2
Date: Tue, 18 Mar 2025 14:01:22 +0000
Message-ID: <390799.rc2001127180@nixpkgs.nixlore.dev>
In-Reply-To: <390799.patch.474d8bd3cf71@nixpkgs.nixlore.dev>
References: <390799@nixpkgs.nixlore.dev> <390799.patch.474d8bd3cf71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390799#discussion_r2001127180
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyzstd/default.nix b/pkgs/development/python-modules/pyzstd/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    description = "Python bindings to Zstandard (zstd) compression library";
> +    homepage = "https://pyzstd.readthedocs.io";
> +    changelog = "https://github.com/Rogdham/pyzstd/blob/${version}/CHANGELOG.md";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [
> +      MattSturgeon
> +      PopeRigby
> +    ];

Could you also cherry-pick b83d795fb5ac7cba717764a12aa6f9ac67956978 ?

Not critical, but it'd be nice to have the maintainers list up to date with master.
