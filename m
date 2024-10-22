From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rime-ice: init at 2024.05.21
Date: Tue, 22 Oct 2024 02:27:59 +0000
Message-ID: <342933.rc1809759991@nixpkgs.nixlore.dev>
In-Reply-To: <342933.patch.92caa3d1a806@nixpkgs.nixlore.dev>
References: <342933@nixpkgs.nixlore.dev> <342933.patch.92caa3d1a806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342933#discussion_r1809759991
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-ice/package.nix b/pkgs/by-name/ri/rime-ice/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    branch = "main";
> +    hardcodeZeroVersion = true;
> +  };
> +
> +  meta = {
> +    description = "Rime 配置：雾凇拼音 | 长期维护的简体词库";
> +    homepage = "https://github.com/iDvel/rime-ice";
> +    license = lib.licenses.gpl3Only;

It is unclear whether the license is `gpl3Only` or `gpl3Plus`.  Please contact upstream.

https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206#how-to-determine-license-3

https://www.gnu.org/licenses/identify-licenses-clearly.html
