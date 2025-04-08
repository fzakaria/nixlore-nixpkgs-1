From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: add contents setting to googleComputeImage
Date: Tue, 08 Apr 2025 10:12:57 +0000
Message-ID: <393749.rc2032864437@nixpkgs.nixlore.dev>
In-Reply-To: <393749.patch.38f2ca6b8044@nixpkgs.nixlore.dev>
References: <393749@nixpkgs.nixlore.dev> <393749.patch.38f2ca6b8044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393749#discussion_r2032864437
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
> @@ -56,6 +56,33 @@ in
> [...]
> +        user and group name that will be set as owner of the files.
> +        `mode', `user', and `group' are optional.
> +        When setting one of `user' or `group', the other needs to be set too.
> +      '';
> +      example = literalExpression ''
> +        [
> +          {
> +            source = "${./default.nix}";

```suggestion
            source = ./default.nix;
```

Is there a reason I am missing that we stringify here or can we keep it simpler?

(these are all nits, not blocking, feel free to ignore)
