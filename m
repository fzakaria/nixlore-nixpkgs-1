From: "mgdelacroix" <mgdelacroix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livekit: init at 1.5.1
Date: Sat, 02 Dec 2023 10:32:50 +0000
Message-ID: <271503.rc1412779195@nixpkgs.nixlore.dev>
In-Reply-To: <271503.rc1412698064@nixpkgs.nixlore.dev>
References: <271503@nixpkgs.nixlore.dev> <271503.rc1412698064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271503#discussion_r1412779195
X-GitHub-Login: mgdelacroix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/livekit-cli/package.nix b/pkgs/by-name/li/livekit-cli/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  subPackages = [ "cmd/livekit-cli" ];
> +
> +  meta = with lib; {
> +    description = "Command line interface to LiveKit";
> +    homepage = "https://livekit.io/";
> +    mainProgram = "livekit-cli";
> +    license = with licenses; [ asl20 ];

Thanks for the suggestion, applied and squashed into a single commit. Could you please point me to the documentation where that recommended format is described?
