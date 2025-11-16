From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] field-monitor: init at 49.1
Date: Sun, 16 Nov 2025 22:44:38 +0000
Message-ID: <392984.rc2532293359@nixpkgs.nixlore.dev>
In-Reply-To: <392984.rc2532270649@nixpkgs.nixlore.dev>
References: <392984@nixpkgs.nixlore.dev> <392984.rc2532270649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392984#discussion_r2532293359
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/field-monitor/package.nix b/pkgs/by-name/fi/field-monitor/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    hash = "sha256-sd+yQLEqMnNNEYofPCd8wXJeNh0TYBS/E9FzrzfGEsk=";
> +  };
> +
> +  mesonBuildType = "release";
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/de.capypara.FieldMonitor --prefix PATH ':' "$out/libexec"
> +  '';

Missed that! Have sorted them now!
