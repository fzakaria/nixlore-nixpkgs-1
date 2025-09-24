From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Wed, 24 Sep 2025 11:32:54 +0000
Message-ID: <388939.rc2375484570@nixpkgs.nixlore.dev>
In-Reply-To: <388939.rc2373125601@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.rc2373125601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2375484570
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postal/update.py b/pkgs/by-name/po/postal/update.py
> @@ -0,0 +1,91 @@
> [...]
> +class PostalRepo:
> +    def __init__(self, owner: str = "postalserver", repo: str = "postal"):
> +        self.owner = owner
> +        self.repo = repo
> +
> +    @property
> +    def latest_tag(self) -> str:
> +        r = requests.get(

Added :)
