From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exo: init at
Date: Wed, 02 Oct 2024 11:53:34 +0000
Message-ID: <345352.rc1784361753@nixpkgs.nixlore.dev>
In-Reply-To: <345352.rc1784329914@nixpkgs.nixlore.dev>
References: <345352@nixpkgs.nixlore.dev> <345352.rc1784329914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345352#discussion_r1784361753
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exo/patch-used-ports-file.patch b/pkgs/by-name/ex/exo/patch-used-ports-file.patch
> @@ -0,0 +1,13 @@
> [...]
> +index f56b21a..796bf86 100644
> +--- a/exo/helpers.py
> ++++ b/exo/helpers.py
> +@@ -34,7 +34,7 @@ def get_system_info():
> + 
> + 
> + def find_available_port(host: str = "", min_port: int = 49152, max_port: int = 65535) -> int:
> +-  used_ports_file = os.path.join(os.path.dirname(os.path.abspath(__file__)), ".exo_used_ports")

Indeed, this was from before I was able to upstream to the patch.
