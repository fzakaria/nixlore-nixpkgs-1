From: "Gordon-BP" <Gordon-BP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] azure-cli-extensions.ssh: init at 2.0.5
Date: Mon, 19 Aug 2024 13:23:15 +0000
Message-ID: <334452.rc1721783543@nixpkgs.nixlore.dev>
In-Reply-To: <334452.rc1721264949@nixpkgs.nixlore.dev>
References: <334452@nixpkgs.nixlore.dev> <334452.rc1721264949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334452#discussion_r1721783543
X-GitHub-Login: Gordon-BP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
> @@ -42,6 +42,20 @@
> [...]
> +    sha256 = "80c98b10d7bf1ce4005b7694aedd05c47355456775ba6125308be65fb0fefc93";
> +    description = "SSH into Azure VMs using RBAC and AAD OpenSSH Certificates";
> +    propagatedBuildInputs =
> +      (with python3Packages; [
> +        oras
> +        oschmod
> +      ])
> +      ++ [ mycli ];

I think it is left over from another manual extension which I copied from. Thanks for pointing it out!
