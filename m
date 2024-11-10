From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beszel-agent: init at 0.7.4; beszel: 0.6.2 -> 0.7.4
Date: Sun, 10 Nov 2024 13:26:43 +0000
Message-ID: <354978.rc1835696026@nixpkgs.nixlore.dev>
In-Reply-To: <354978.rc1835680636@nixpkgs.nixlore.dev>
References: <354978@nixpkgs.nixlore.dev> <354978.rc1835680636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354978#discussion_r1835696026
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beszel-agent/package.nix b/pkgs/by-name/be/beszel-agent/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  subPackages = [ "cmd/agent" ];
> +
> +  postInstall = ''
> +    mv $out/bin/agent $out/bin/${meta.mainProgram}
> +  '';
> +
> +  meta = with lib; {

I don't mind removing `with lib`: will do. Could you elaborate what's wrong about it?

I do not mind updating the title, but I didn't see anything about PR titles in CONTRIBUTION.md (I must have missed it).

I'd rather not go and re-read CONTRIBUTION.md again (it changed very little from what I remember and... it's a boring read).

If you have a correct title in mind, could you please suggest it? (also, feel free to edit it yourself if github allows it)
