From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.noisereduce: init at 3.0.2
Date: Wed, 27 Nov 2024 07:25:01 +0000
Message-ID: <359500.rc1860064429@nixpkgs.nixlore.dev>
In-Reply-To: <359500.patch.df963f8a07eb@nixpkgs.nixlore.dev>
References: <359500@nixpkgs.nixlore.dev> <359500.patch.df963f8a07eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359500#discussion_r1860064429
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/noisereduce/default.nix b/pkgs/development/python-modules/noisereduce/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  build-system = [
> +    numpy
> +    scipy
> +    librosa
> +    tqdm
> +  ];

```suggestion
  build-system = [ setuptools ];

  dependencies = [
    numpy
    scipy
    librosa
    tqdm
    matplotlib
  ];
```

See https://github.com/timsainb/noisereduce/blob/v3.0.2/setup.py#L24
