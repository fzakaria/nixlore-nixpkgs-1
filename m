From: "judgeNotFound" <judgeNotFound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-zulip-bridge: init at 0.4.1
Date: Sun, 15 Sep 2024 11:27:43 +0000
Message-ID: <337953.rc1760025969@nixpkgs.nixlore.dev>
In-Reply-To: <337953.rc1760025429@nixpkgs.nixlore.dev>
References: <337953@nixpkgs.nixlore.dev> <337953.rc1760025429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337953#discussion_r1760025969
X-GitHub-Login: judgeNotFound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zu/zulip-emoji-mapping/package.nix b/pkgs/by-name/zu/zulip-emoji-mapping/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    owner = "GearKite";
> +    repo = "zulip-emoji-mapping";
> +    rev = "v${version}";
> +    hash = "sha256-logm5uAnLAcFqI7mUxKEO9ZmHqRkd6CFiCW4B5tqZzg=";
> +  };
> +
> +  buildInputs = with python3Packages; [
> +    setuptools

I'm not sure what you mean. Do you mean that we could also use `dependencies = [ ... ]`?
