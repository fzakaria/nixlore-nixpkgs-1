From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.crewai: init at 0.80.0
Date: Thu, 28 Nov 2024 18:18:45 +0000
Message-ID: <359718.rc1862575141@nixpkgs.nixlore.dev>
In-Reply-To: <359718.patch.751082e0a3dd@nixpkgs.nixlore.dev>
References: <359718@nixpkgs.nixlore.dev> <359718.patch.751082e0a3dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359718#discussion_r1862575141
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/embedchain/default.nix b/pkgs/development/python-modules/embedchain/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +  '';
> +
> +  pythonImportsCheck = [ "embedchain" ];
> +
> +  meta = {
> +    description = "Embedchain is a RAG framework to create data pipelines. It loads, indexes, retrieves and syncs all the data.";
> +    downloadPage = "https://github.com/mem0ai/mem0/releases";
> +    homepage = "https://python.langchain.com/docs/integrations/retrievers/embedchain/";

```suggestion
    homepage = "https://github.com/mem0ai/mem0/tree/main/embedchain";
```
