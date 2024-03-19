From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vidmerger : init at 0.3.2
Date: Tue, 19 Mar 2024 07:55:09 +0000
Message-ID: <296636.rc1529885571@nixpkgs.nixlore.dev>
In-Reply-To: <296636.patch.f6a2293c893f@nixpkgs.nixlore.dev>
References: <296636@nixpkgs.nixlore.dev> <296636.patch.f6a2293c893f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296636#discussion_r1529885571
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vidmerger/package.nix b/pkgs/by-name/vi/vidmerger/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  buildInputs = [
> +    # Example Run-time Additional Dependencies
> +    ffmpeg
> +  ];
> +  meta = with lib; {
> +    description = "Merge video & audio files via CLI ";
> +    homepage = "https://github.com/TGotwig/vidmerger";
> +    license = licenses.free;

```suggestion
    license = licenses.unfree;
```
Project says it's MIT, but the repo has no license file, so it should be considered unfree.
