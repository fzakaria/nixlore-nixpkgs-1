From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] progress-tracker: init at 1.5.1
Date: Tue, 02 Jul 2024 18:30:51 +0000
Message-ID: <324099.rc1662987416@nixpkgs.nixlore.dev>
In-Reply-To: <324099.patch.88e90072b004@nixpkgs.nixlore.dev>
References: <324099@nixpkgs.nixlore.dev> <324099.patch.88e90072b004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324099#discussion_r1662987416
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/progress-tracker/package.nix b/pkgs/by-name/pr/progress-tracker/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    gtk4
> +    gtkmm4
> +    libadwaita
> +    pcre2
> +    tinyxml-2
> +  ];
> +
> +  patchPhase = ''

```suggestion
  postPatch = ''
```

Don't define it here, as people will find they cannot define `patches` easily when overriding.
