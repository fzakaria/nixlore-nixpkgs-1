From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] keila: init at 0.15.1
Date: Thu, 14 Nov 2024 16:52:41 +0000
Message-ID: <296181.rc1842582161@nixpkgs.nixlore.dev>
In-Reply-To: <296181.patch.d7f0f9e21717@nixpkgs.nixlore.dev>
References: <296181@nixpkgs.nixlore.dev> <296181.patch.d7f0f9e21717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296181#discussion_r1842582161
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/keila/default.nix b/pkgs/servers/keila/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  mixNixDeps = import ./mix_deps.nix {
> +    inherit beamPackages lib;
> +  };
> +
> +  meta = with lib; {
> +    description = "Keila is an Open Source alternative to newsletter tools like Mailchimp or Sendinblue.";

```suggestion
    description = "Open Source alternative to newsletter tools like Mailchimp or Sendinblue";
```
