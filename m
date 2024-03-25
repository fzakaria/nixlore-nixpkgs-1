From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpdevil 1.11.1 -> plattenalbum 2.0.1
Date: Mon, 25 Mar 2024 14:50:21 +0000
Message-ID: <298658.rc1537721971@nixpkgs.nixlore.dev>
In-Reply-To: <298658.patch.dd535df3aab6@nixpkgs.nixlore.dev>
References: <298658@nixpkgs.nixlore.dev> <298658.patch.dd535df3aab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298658#discussion_r1537721971
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plattenalbum/package.nix b/pkgs/by-name/pl/plattenalbum/package.nix
> @@ -1,25 +1,25 @@
> [...]
>      rev = "refs/tags/v${version}";
> -    sha256 = "sha256-ooNZSsVtIeueqgj9hR9OZp08qm8gGokiq8IU3U/ZV5w=";
> +    sha256 = "sha256-rxHtcKbvwoOteSD3gC0uEp+3GCUFpKWoicznELVilpY=";
>    };
>  
>    format = "other";
>  
>    nativeBuildInputs = [

It's better to make this list vertical, but not a big problem since the official formatter will be out soon
