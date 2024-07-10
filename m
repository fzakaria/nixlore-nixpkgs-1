From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mdk3-master: init at 6-unstable-2015-05-24
Date: Wed, 10 Jul 2024 15:38:35 +0000
Message-ID: <298469.rc1672533018@nixpkgs.nixlore.dev>
In-Reply-To: <298469.patch.f8d95aeede59@nixpkgs.nixlore.dev>
References: <298469@nixpkgs.nixlore.dev> <298469.patch.f8d95aeede59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298469#discussion_r1672533018
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdk3-master/package.nix b/pkgs/by-name/md/mdk3-master/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Modifications to MDK3 to reboot Access Points";
> +    homepage = "https://github.com/charlesxsh/mdk3-master";
> +    changelog = "https://github.com/charlesxsh/mdk3-master/blob/${src.rev}/CHANGELOG";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ pinpox ];
> +    mainProgram = "mdk3-master";

```suggestion
    mainProgram = "mdk3";
```
