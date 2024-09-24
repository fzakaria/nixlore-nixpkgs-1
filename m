From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alive2: init at 0-unstable-2024-09-23
Date: Tue, 24 Sep 2024 09:11:30 +0000
Message-ID: <341643.rc1772965085@nixpkgs.nixlore.dev>
In-Reply-To: <341643.rc1772484842@nixpkgs.nixlore.dev>
References: <341643@nixpkgs.nixlore.dev> <341643.rc1772484842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341643#discussion_r1772965085
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alive2/package.nix b/pkgs/by-name/al/alive2/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    repo = "alive2";
> +    rev = "05a964284056b38a6dc1f807e7acad64a0308328";
> +    sha256 = "sha256-9Wwt5p6Zg+A8CRs5DSMqxMmapNRBzdL5IzaqXp0drDA=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    git

I mean remove git ad `buildInputs`
