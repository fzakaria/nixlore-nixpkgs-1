From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] os-agent: init at 1.6.0
Date: Tue, 07 Jan 2025 16:08:46 +0000
Message-ID: <369713.rc1905690451@nixpkgs.nixlore.dev>
In-Reply-To: <369713.rc1905682286@nixpkgs.nixlore.dev>
References: <369713@nixpkgs.nixlore.dev> <369713.rc1905682286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369713#discussion_r1905690451
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/os-agent/package.nix b/pkgs/by-name/os/os-agent/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  vendorHash = "sha256-zWvvQsEBtGX2qa6HoG2sYv8q5fi/wM0eDQa8jLjh4+A=";
> +
> +  ldFlags = [
> +    "-X main.version="
> +  ];
> +
> +  meta = {

I can add the `passthru script` but there is no version command.
