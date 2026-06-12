From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cable: init at 0.10.9
Date: Fri, 12 Jun 2026 23:14:06 +0000
Message-ID: <530353.rc3406702304@nixpkgs.nixlore.dev>
In-Reply-To: <530353.patch.2f34fbb6ae2c@nixpkgs.nixlore.dev>
References: <530353@nixpkgs.nixlore.dev> <530353.patch.2f34fbb6ae2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530353#discussion_r3406702304
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260612231406.DGhoK3050a7f4-TUhIZ-ztILAuq6BJfh2Nkmih9sp2Q@z>

> diff --git a/pkgs/development/python-modules/jack-client/default.nix b/pkgs/development/python-modules/jack-client/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  meta = {
> +    description = "JACK Audio Connection Kit client for Python";
> +    homepage = "https://github.com/spatialaudio/jackclient-python";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ DimseBoms ];
> +    platforms = lib.platforms.linux;
> +  };
> +}

```suggestion
})
```
