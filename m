From: "calliecameron" <calliecameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add promptfont
Date: Sat, 12 Dec 2026 13:15:45 +0000
Message-ID: <601281.rc4898644822@nixpkgs.nixlore.dev>
In-Reply-To: <601281.rc4898409301@nixpkgs.nixlore.dev>
References: <601281@nixpkgs.nixlore.dev> <601281.rc4898409301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601281#discussion_r4898644822
X-GitHub-Login: calliecameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212131545.OBrQI5pbWP55laMzK7IQzeDcsfSdAzyIGPXAHPeZ7Ko@z>

> diff --git a/pkgs/by-name/pr/promptfont/package.nix b/pkgs/by-name/pr/promptfont/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  pname = "promptfont";
> +  version = version;
> +
> +  src = fetchzip {
> +    url = "https://codeberg.org/shinmera/promptfont/releases/download/v${version}/promptfont.zip";
> +    hash = "sha256-TsJRKQ9Erg4pnKxlsRAr5a4ORPJr/CcKI76Dy4ZNVYw=";
> +    stripRoot = false;
> +  };

The font files aren't checked in - the repo only contains the source SVGs and a build script. I can switch to that if you prefer.
