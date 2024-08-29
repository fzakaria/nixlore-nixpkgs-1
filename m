From: "rcmlz" <rcmlz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.6.1
Date: Thu, 29 Aug 2024 14:58:59 +0000
Message-ID: <326102.rc1736414562@nixpkgs.nixlore.dev>
In-Reply-To: <326102.rc1735367085@nixpkgs.nixlore.dev>
References: <326102@nixpkgs.nixlore.dev> <326102.rc1735367085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326102#discussion_r1736414562
X-GitHub-Login: rcmlz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +  # - Open https://www.lernsoftware-filius.de/Herunterladen and copy download link to clipboard.
> +  #   (e.g. https://www.lernsoftware-filius.de/downloads/Setup/filius-2.5.1.zip)
> +  # - identify the new version string.
> +  version = "2.5.1";
> +
> +  # - Open http://web.archive.org and paste download link from clipboard into "Save Page Now" field and hit the "Save Page" button.
> +  # - Unselect "Save Error Pages" and hit "Save Page" again.
> +  # - Wait for the archive link to be generated and copy it to the url field - adjust hash accordingly.

Updating the jar-download from 2.5.1 to 2.6.1 took me 5 Minutes. I guess I would have to invest much more time to go down the build-ourself-road.

I suppose updating yearly before school starts to a new version is enough for a start. Most teacher would not switch to a new version of a software during a term anyway - just to be save.

I would prefer to simply use the .jar file and not build from gitlab.
