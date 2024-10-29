From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt-lint: init at 0.9.2
Date: Tue, 29 Oct 2024 07:28:06 +0000
Message-ID: <351946.rc1820235282@nixpkgs.nixlore.dev>
In-Reply-To: <351946.patch.f74dfe489ea9@nixpkgs.nixlore.dev>
References: <351946@nixpkgs.nixlore.dev> <351946.patch.f74dfe489ea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351946#discussion_r1820235282
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/salt-lint/package.nix b/pkgs/by-name/sa/salt-lint/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    python3Packages.pytestCheckHook
> +    versionCheckHook
> +  ];
> +
> +  versionCheckProgramArg = [ "--version" ];
> +
> +  meta = {
> +    description = "A command-line utility that checks for best practices in SaltStack.";

```suggestion
    description = "Command-line utility that checks for best practices in SaltStack";
``
