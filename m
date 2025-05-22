From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wordfence-cli: init at 5.0.1
Date: Thu, 22 May 2025 17:52:04 +0000
Message-ID: <409458.rc2103110649@nixpkgs.nixlore.dev>
In-Reply-To: <409458.patch.d69e4c1df409@nixpkgs.nixlore.dev>
References: <409458@nixpkgs.nixlore.dev> <409458.patch.d69e4c1df409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409458#discussion_r2103110649
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordfence-cli/package.nix b/pkgs/by-name/wo/wordfence-cli/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +          }
> +          ''
> +            wordfence --version | grep -F "Vectorscan Supported: Yes"
> +            touch $out
> +          '';
> +    };
> +
> +    meta = with lib; {

Since there are other changes, if you could remove the `with lib;` at the same time that would be great.
```suggestion
    meta = {
```
