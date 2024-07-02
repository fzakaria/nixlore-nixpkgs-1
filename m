From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendataeditor: init at 1.0.0
Date: Tue, 02 Jul 2024 15:42:59 +0000
Message-ID: <323575.rc1662771985@nixpkgs.nixlore.dev>
In-Reply-To: <323575.patch.da8be0559089@nixpkgs.nixlore.dev>
References: <323575@nixpkgs.nixlore.dev> <323575.patch.da8be0559089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323575#discussion_r1662771985
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-data-editor/package.nix b/pkgs/by-name/op/open-data-editor/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    longDescription = ''
> +      No-code application to explore and publish all kinds of data: datasets, tables, charts, maps, stories, and more.
> +      Forever free and open source project powered by open standards and generative AI.
> +    '';
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ByteSudoer ];
> +    platforms = [ "x86_64-darwin" "x86_64-linux" ];
> +    mainProgram = "opendataeditor";

```suggestion
    mainProgram = "opendataeditor";
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
```
