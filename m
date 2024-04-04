From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] akkoma: 3.11.0 -> 3.12.1
Date: Thu, 04 Apr 2024 14:26:34 +0000
Message-ID: <300343.rc1551791960@nixpkgs.nixlore.dev>
In-Reply-To: <300343.patch.d598b5d88da2@nixpkgs.nixlore.dev>
References: <300343@nixpkgs.nixlore.dev> <300343.patch.d598b5d88da2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300343#discussion_r1551791960
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -366,6 +366,10 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>    - The `erlang_node_short_name`, `erlang_node_name`, `port` and `options` configuration parameters are gone, and have been replaced with an `environment` parameter.
>      Use the appropriate [environment variables](https://hexdocs.pm/livebook/readme.html#environment-variables) inside `environment` to configure the service instead.
>  
> +- `akkoma` now requires setting the base URL for uploaded media (`settings."Pleroma.Upload".base_url`).
> +  This is recommended to be a separate (sub)domain to the one Akkoma is hosted at.
> +  See [here]() for more details.

The same is true for the proxy functionality (if used). I'd add something about that too.

And you probably wanted to link to https://meta.akkoma.dev/t/akkoma-stable-2024-03-securer-i-barely-know-her/681#explicit-upload-and-media-proxy-domains-5 ? :)
