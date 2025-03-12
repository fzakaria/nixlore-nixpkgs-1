From: "skal-hs" <skal-hs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openeb: init at 5.1.0
Date: Wed, 12 Mar 2025 13:00:09 +0000
Message-ID: <383974.rc1991453077@nixpkgs.nixlore.dev>
In-Reply-To: <383974.rc1991165519@nixpkgs.nixlore.dev>
References: <383974@nixpkgs.nixlore.dev> <383974.rc1991165519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383974#discussion_r1991453077
X-GitHub-Login: skal-hs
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

hmm... somehow, i can't edit this file either in this commit or as a new pull request...

![Screenshot 2025-03-12 at 13 58 08](https://github.com/user-attachments/assets/1800d26a-577c-4d95-824f-9ce5911d7f84)
