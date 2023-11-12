From: "AsbjornOlling" <AsbjornOlling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emocli: init at 1.0.0
Date: Sun, 12 Nov 2023 15:25:30 +0000
Message-ID: <266900.rc1390432316@nixpkgs.nixlore.dev>
In-Reply-To: <266900.rc1390286201@nixpkgs.nixlore.dev>
References: <266900@nixpkgs.nixlore.dev> <266900.rc1390286201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266900#discussion_r1390432316
X-GitHub-Login: AsbjornOlling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emocli/package.nix b/pkgs/by-name/em/emocli/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    url = "https://unicode.org/Public/emoji/15.1/emoji-test.txt";
> +    sha256 = "sha256-2HbuJJqijqp2z6bfqnAoR6jROwYqpIjUZdA5XugTftk=";
> +  };
> +  meta = with lib; {
> +    homepage = "https://gitlab.com/AsbjornOlling/emocli";
> +    description = "The emoji picker for your command line";
> +    license = licenses.eupl12;
> +    maintainers = with maintainers; [ asbjornolling ];

Looks like I missed that tag. Thanks.
Fixed :)
