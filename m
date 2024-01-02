From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-mirror: init at 0.5.4
Date: Tue, 02 Jan 2024 11:20:36 +0000
Message-ID: <278162.rc1439359002@nixpkgs.nixlore.dev>
In-Reply-To: <278162.rc1439305850@nixpkgs.nixlore.dev>
References: <278162@nixpkgs.nixlore.dev> <278162.rc1439305850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278162#discussion_r1439359002
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apt-mirror/package.nix b/pkgs/by-name/ap/apt-mirror/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A tool that provides the ability to mirror any parts of apt sources";
> +    homepage = "https://github.com/apt-mirror/apt-mirror";
> +    changelog = "https://github.com/apt-mirror/apt-mirror/blob/${src.rev}/CHANGELOG";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ ];

@arthsmn you have created this PR to address https://github.com/NixOS/nixpkgs/issues/276763
but actually is have no experience with apt-mirror ? ( which is totally fine )

then we need to disambiguate what 
```
meta.maintainers must be set
```

means.

I always interpreted it as `maintainers` must be set to something other than empty list. After we find the answer  we should update documentation after this to remove ambiguation.

so whats the correct interpretation. maybe @Janik-Haag @natsukium  can help ? 

EDIT: i embarrassingly misspelled @natsukium's username
