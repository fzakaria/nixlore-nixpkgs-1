From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openeb: init at 5.1.0
Date: Wed, 12 Mar 2025 13:01:12 +0000
Message-ID: <383974.rc1991454676@nixpkgs.nixlore.dev>
In-Reply-To: <383974.rc1991165519@nixpkgs.nixlore.dev>
References: <383974@nixpkgs.nixlore.dev> <383974.rc1991165519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383974#discussion_r1991454676
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openeb/package.nix b/pkgs/by-name/op/openeb/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +      wrapProgram $binary \
> +        --set LD_LIBRARY_PATH ${libGL}/lib
> +    done
> +  '';
> +
> +  meta = {
> +    description = "Open source SDK to create applications leveraging event-based vision hardware equipment";
> +    maintainers = with lib.maintainers; [ gebner ];

You would need to edit it locally.
