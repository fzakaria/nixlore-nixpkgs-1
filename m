From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aeron-cpp: init at 1.42.1
Date: Mon, 20 Nov 2023 13:10:24 +0000
Message-ID: <268707.rc1399185634@nixpkgs.nixlore.dev>
In-Reply-To: <268707.r1739789374@nixpkgs.nixlore.dev>
References: <268707@nixpkgs.nixlore.dev> <268707.r1739789374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268707#discussion_r1399185634
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/aeron-cpp/default.nix b/pkgs/servers/aeron-cpp/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +     mkdir --parents "$out"
> +     cp --archive --verbose --target-directory="$out" install/*
> +  '';
> +
> +  meta = {
> +    description = "Aeron Messaging C++ Library";
> +    homepage = "https://github.com/real-logic/aeron";
> +  };

Missing `license` and `maintainer`
