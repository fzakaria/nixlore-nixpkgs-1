From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ios-safari-remote-debug: init at unstable-2024-09-09
Date: Wed, 30 Oct 2024 09:59:37 +0000
Message-ID: <326885.rc1822260827@nixpkgs.nixlore.dev>
In-Reply-To: <326885.patch.1a749ea80c06@nixpkgs.nixlore.dev>
References: <326885@nixpkgs.nixlore.dev> <326885.patch.1a749ea80c06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326885#discussion_r1822260827
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/io/ios-safari-remote-debug/package.nix b/pkgs/by-name/io/ios-safari-remote-debug/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A remote debugger for iOS Safari";
> +    homepage = "https://git.gay/besties/ios-safari-remote-debug";
> +    license = licenses.agpl3Plus;
> +    mainProgram = "ios-safari-remote-debug";
> +    maintainers = with maintainers; [ paveloom ];
> +  };

```suggestion
  meta = {
    description = "Remote debugger for iOS Safari";
    homepage = "https://git.gay/besties/ios-safari-remote-debug";
    license = lib.licenses.agpl3Plus;
    mainProgram = "ios-safari-remote-debug";
    maintainers = with lib.maintainers; [ paveloom ];
  };
```
