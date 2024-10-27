From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parpd: init 2.3.0
Date: Sun, 27 Oct 2024 15:49:44 +0000
Message-ID: <346418.rc1818128666@nixpkgs.nixlore.dev>
In-Reply-To: <346418.patch.b84c307eb05f@nixpkgs.nixlore.dev>
References: <346418@nixpkgs.nixlore.dev> <346418.patch.b84c307eb05f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346418#discussion_r1818128666
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parpd/package.nix b/pkgs/by-name/pa/parpd/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-6qmoAW9jm7xMRHZUMQLpe0N+UeVnQP8dC4+Iq+d5Eaw=";
> +  };
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://github.com/NetworkConfiguration/parpd";

```suggestion
    homepage = "https://roy.marples.name/projects/parpd";
```
