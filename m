From: "XBagon" <XBagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gate: init at 0.36.7
Date: Tue, 07 May 2024 15:39:16 +0000
Message-ID: <309073.rc1592699880@nixpkgs.nixlore.dev>
In-Reply-To: <309073.rc1592672970@nixpkgs.nixlore.dev>
References: <309073@nixpkgs.nixlore.dev> <309073.rc1592672970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309073#discussion_r1592699880
X-GitHub-Login: XBagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gate/package.nix b/pkgs/by-name/ga/gate/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  vendorHash = "sha256-dswNJQWqN+u/mnpbj9se2j9uEi0ewNTXVlN3WnNbcyg=";
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  meta = {
> +    description = "High-Performance, Low-Memory, Lightweight, Extensible Minecraft Reverse Proxy";
> +    longDescription = "Gate is an extensible, high performant & paralleled Minecraft proxy server with scalability, flexibility & excellent server version support - written in Go and ready for the cloud!";

Is there a suggested maximum line length? I couldn't find any, but adjusted it to your suggestion now. I guess something around 100?
