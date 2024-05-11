From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli: sync with botocore
Date: Sat, 11 May 2024 12:04:34 +0000
Message-ID: <310068.rc1597437030@nixpkgs.nixlore.dev>
In-Reply-To: <310068.rc1597426776@nixpkgs.nixlore.dev>
References: <310068@nixpkgs.nixlore.dev> <310068.rc1597426776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310068#discussion_r1597437030
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli/default.nix b/pkgs/tools/admin/awscli/default.nix
> @@ -8,82 +8,89 @@
> [...]
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-M4KzuQ+srPfk85P5QeQfVMorSKWhmNhdX4AY0AeRDTQ=";
> -  };
> +    src = fetchPypi {
> +      inherit pname version;
> +      hash = "sha256-GPcXkl2H0XNaeqt2/qD5+KvW23dRB0X+zLWo9hLigQM=";

Yes, that's why I updated the updateScript.
I will update botocore's updateScript as well.
