From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ansible-navigator: init at 24.2.0; ansible-builder: init at 3.0.1; bindep: init at 2.11.0; onigurumacffi: init at 1.3.0
Date: Tue, 02 Apr 2024 13:24:43 +0000
Message-ID: <290631.rc1547880161@nixpkgs.nixlore.dev>
In-Reply-To: <290631.rc1508849800@nixpkgs.nixlore.dev>
References: <290631@nixpkgs.nixlore.dev> <290631.rc1508849800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290631#discussion_r1547880161
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-navigator/default.nix b/pkgs/development/python-modules/ansible-navigator/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    jinja2
> +    jsonschema
> +    tzdata
> +    onigurumacffi
> +  ];
> +
> +  patchPhase = ''
> +    # upper version limit on setuptools and setuptools-scm-git-archive aren't required

The upper version limit was actually a mistake, it's only needed for `ansible-builder`. The git-archive thing is resolved upstream but not release yet. I hope it's fine like that
