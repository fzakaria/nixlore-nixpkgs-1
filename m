From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talhelper: init at 3.0.28
Date: Tue, 10 Jun 2025 06:50:38 +0000
Message-ID: <415419.rc2137053224@nixpkgs.nixlore.dev>
In-Reply-To: <415419.patch.1781d084cbf1@nixpkgs.nixlore.dev>
References: <415419@nixpkgs.nixlore.dev> <415419.patch.1781d084cbf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415419#discussion_r2137053224
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/talhelper/package.nix b/pkgs/by-name/ta/talhelper/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    longDescription = ''
> +      Talhelper is a helper tool to help creating Talos Linux cluster
> +      in your GitOps repository.
> +    '';
> +    homepage = "https://github.com/budimanjojo/talhelper";
> +    mainProgram = "talhelper";
> +    maintainers = with maintainers; [ madeddie ];
> +    license = licenses.bsd3;

```suggestion
  meta = {
    changelog = "https://github.com/budimanjojo/talhelper/releases/tag/v${finalAttrs.version}";
    description = "A tool to help creating Talos kubernetes cluster";
    longDescription = ''
      Talhelper is a helper tool to help creating Talos Linux cluster
      in your GitOps repository.
    '';
    homepage = "https://github.com/budimanjojo/talhelper";
    mainProgram = "talhelper";
    maintainers = with lib.maintainers; [ madeddie ];
    license = lib.licenses.bsd3;
```
