From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.x-transformers: init at 1.32.2
Date: Wed, 07 Aug 2024 07:21:46 +0000
Message-ID: <332726.rc1706510240@nixpkgs.nixlore.dev>
In-Reply-To: <332726.rc1706089498@nixpkgs.nixlore.dev>
References: <332726@nixpkgs.nixlore.dev> <332726.rc1706089498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332726#discussion_r1706510240
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/x-transformers/default.nix b/pkgs/development/python-modules/x-transformers/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    hash = "sha256-NUIlJ+N2/6kz3rI0oc7bfYVWnMkZhvfljQ6zSwBPkWo=";
> +  };
> +
> +  build-system = [ setuptools ];
> +  nativeBuildInputs = [
> +    wheel
> +    pytest-runner
> +  ];

No it's needed. here is the output after removing that dependency 
![image](https://github.com/user-attachments/assets/995f4ec2-8a8b-4972-b994-c664ae574dd0)
