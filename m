From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beszel-agent: init at 0.7.4; beszel: 0.6.2 -> 0.7.4
Date: Sun, 10 Nov 2024 13:27:48 +0000
Message-ID: <354978.rc1835696197@nixpkgs.nixlore.dev>
In-Reply-To: <354978.rc1835680636@nixpkgs.nixlore.dev>
References: <354978@nixpkgs.nixlore.dev> <354978.rc1835680636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354978#discussion_r1835696197
X-GitHub-Login: Bot-wxt1221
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

Someone has already rename the title.

We're removing with lib; because it make it too long to evaluate.
