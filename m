From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGoModule: Use the `env` attribute to pass environment variables
Date: Thu, 28 Nov 2024 07:32:16 +0000
Message-ID: <359641.rc1861640394@nixpkgs.nixlore.dev>
In-Reply-To: <359641.patch.3b1ec755ca88@nixpkgs.nixlore.dev>
References: <359641@nixpkgs.nixlore.dev> <359641.patch.3b1ec755ca88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359641#discussion_r1861640394
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -176,13 +176,13 @@ Following example could be used to only build the example-cli and example-server
>  
>  Specified as a string or list of strings. Causes the builder to skip building child packages that match any of the provided values.
>  
> -### `CGO_ENABLED` {#var-go-CGO_ENABLED}
> +### `env.CGO_ENABLED` {#var-go-CGO_ENABLED}

There is a section about "Controlling the Go environment" (L248), which is hinting at GOFLAGS and the other things you'd like to see in `env.`. Maybe we can somehow join these? Preferably move that sec directly under the var section and env.CGO_ENABLED into it.
