From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] gnome48Extensions: init
Date: Wed, 07 May 2025 07:22:03 +0000
Message-ID: <403591.rc2076973164@nixpkgs.nixlore.dev>
In-Reply-To: <403591.patch.b34b339d4e7c@nixpkgs.nixlore.dev>
References: <403591@nixpkgs.nixlore.dev> <403591.patch.b34b339d4e7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403591#discussion_r2076973164
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -217,9 +217,10 @@ def process_extension(extension: Dict[str, Any]) -> Optional[Dict[str, Any]]:
>  
>  @contextmanager
>  def request(url: str, retries: int = 5, retry_codes: List[int] = [ 500, 502, 503, 504 ]):
> +    req = urllib.request.Reqeust(url, {'User-Agent': 'NixpkgsGnomeExtensionUpdate (+https://github.com/NixOS/nixpkgs)'})

Typo: Reqeust
