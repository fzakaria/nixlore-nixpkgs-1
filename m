From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taldir: init at 1.0.5
Date: Wed, 30 Apr 2025 15:13:37 +0000
Message-ID: <403063.rc2068891422@nixpkgs.nixlore.dev>
In-Reply-To: <403063.patch.5314fe947d13@nixpkgs.nixlore.dev>
References: <403063@nixpkgs.nixlore.dev> <403063.patch.5314fe947d13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403063#discussion_r2068891422
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taldir/package.nix b/pkgs/by-name/ta/taldir/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ];
> +
> +  # dial error (dial tcp [::1]:5432: connect: connection refused)
> +  doCheck = false;
> +
> +  meta = {
> +    homepage = "https://git.taler.net/taldir.git";
> +    description = "Directory service to resolve wallet mailboxes by messenger addresses.";

[meta.description](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes) should not end in a period

```suggestion
    description = "Directory service to resolve wallet mailboxes by messenger addresses";
```
