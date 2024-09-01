From: "rcmlz" <rcmlz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.6.1
Date: Sun, 01 Sep 2024 15:53:58 +0000
Message-ID: <326102.rc1740152707@nixpkgs.nixlore.dev>
In-Reply-To: <326102.rc1735367085@nixpkgs.nixlore.dev>
References: <326102@nixpkgs.nixlore.dev> <326102.rc1735367085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326102#discussion_r1740152707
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

> @rcmlz i doubt any classrooms use NixOS though

I know of one teacher that uses NixOS inside a VM in classrooms - me. Students are required to install only VirtualBox (WIndows and Mac) or UTM (Mac with M1/2/3/4 chip) and then simply launch a teacher-supplied NixOS-VM that serves as a standardized Programming and Learning Environment. All software needed is installed and setup.

Bigest challenge is to ensure that students set the right resolution and zoom factor and keyboard/language. 
Appart from that they do not care much about the OS - as long as everything works! BTW: the teacher uses the identical VM - so if things work there, they work also on each and every student VM.
