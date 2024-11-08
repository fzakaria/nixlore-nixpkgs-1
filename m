From: "secobarbital" <secobarbital@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elasticsearchPlugins.analysis-smartcn: init at 7.17.16
Date: Fri, 08 Nov 2024 16:59:42 +0000
Message-ID: <343320.rc1834752252@nixpkgs.nixlore.dev>
In-Reply-To: <343320.rc1827047112@nixpkgs.nixlore.dev>
References: <343320@nixpkgs.nixlore.dev> <343320.rc1827047112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343320#discussion_r1834752252
X-GitHub-Login: secobarbital
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/elasticsearch/plugins.nix b/pkgs/servers/search/elasticsearch/plugins.nix
> @@ -97,6 +97,24 @@ in
> [...]
> +          "sha256-Ym2h7Qe+L4PFhcFjsSBSfXbYoG3PgfaVKXfkaPwvuFM="
> +        else
> +          throw "unsupported version ${version} for plugin ${pluginName}";
> +    };
> +    meta = with lib; {
> +      homepage = "https://github.com/elastic/elasticsearch/tree/master/plugins/analysis-smartcn";
> +      description = "Smart Chinese Analysis plugin integrates Lucene Smart Chinese analysis module into Elasticsearch";
> +      license = licenses.asl20;

Thank you for the suggestion. I went ahead and made the change to all the plugins.
