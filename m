From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 2.11.2 -> 2.11.4
Date: Tue, 13 Aug 2024 06:02:03 +0000
Message-ID: <333435.rc1714709873@nixpkgs.nixlore.dev>
In-Reply-To: <333435.patch.07a9153247d5@nixpkgs.nixlore.dev>
References: <333435@nixpkgs.nixlore.dev> <333435.patch.07a9153247d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333435#discussion_r1714709873
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -24,13 +24,13 @@
> [...]
> +  version = "2.11.3";
>  
>    src = fetchFromGitHub {
>      owner = "paperless-ngx";
>      repo = "paperless-ngx";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-2VmV8Z8TDacc4qZePG87ZgnBydLdm+anpmk8gFKbSLM=";
> +    hash = "sha256-ZHPazQxMW2hTpHaXAlLBkjW+AzVTQMQ03xWLrGiXgiU=";

```suggestion
    hash = "sha256-qqOTW7qgaZfNFYgVIDdwVh9KlT3Z6g8EALMOv39aRVc=";
```
