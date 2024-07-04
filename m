From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adif-multitool: init at 0.1.12-rc1
Date: Thu, 04 Jul 2024 17:04:54 +0000
Message-ID: <315959.rc1665926486@nixpkgs.nixlore.dev>
In-Reply-To: <315959.patch.057ff14375a6@nixpkgs.nixlore.dev>
References: <315959@nixpkgs.nixlore.dev> <315959.patch.057ff14375a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315959#discussion_r1665926486
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adif-multitool/package.nix b/pkgs/by-name/ad/adif-multitool/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Command-line program for working with ham logfiles.";
> +    homepage = "https://github.com/flwyd/adif-multitool";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ mafo ];
> +    mainProgram = "adifmt";
> +  };

Where is the `meta.platforms`?
