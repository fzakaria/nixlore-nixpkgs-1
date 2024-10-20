From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: use finalAttrs pattern
Date: Sun, 20 Oct 2024 06:53:20 +0000
Message-ID: <349913.rc1807673142@nixpkgs.nixlore.dev>
In-Reply-To: <349913.rc1807655789@nixpkgs.nixlore.dev>
References: <349913@nixpkgs.nixlore.dev> <349913.rc1807655789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349913#discussion_r1807673142
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rdkafka/default.nix b/pkgs/development/libraries/rdkafka/default.nix
> @@ -1,13 +1,13 @@
> [...]
>    pname = "rdkafka";
>    version = "2.5.3";
>  
>    src = fetchFromGitHub {
>      owner = "confluentinc";
>      repo = "librdkafka";
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";

I fully agree with you and I can't wait this to arrive... but AFAIK, I haven't seen yet such an initiative. The reason why I do it manually when I have the opportunity.

I added this non-blocking comment just to inform the contributor, it was not mandatory, but also because that specific line was modified. Anyway, I'm glad you made it.

Going to merge this PR as soon as CI is green.

Thank you!
