From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calamares: improve unfree check box description
Date: Fri, 18 Oct 2024 07:37:58 +0000
Message-ID: <349447.rc1806025914@nixpkgs.nixlore.dev>
In-Reply-To: <349447.rc1805946345@nixpkgs.nixlore.dev>
References: <349447@nixpkgs.nixlore.dev> <349447.rc1805946345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349447#discussion_r1806025914
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/calamares/0004-Adds-unfree-qml-to-packagechooserq.patch b/pkgs/tools/misc/calamares/0004-Adds-unfree-qml-to-packagechooserq.patch
> @@ -78,7 +78,7 @@ index 000000000..5e36d77d9
>  +                    width: 600
>  +                    height: 150
>  +                    anchors.centerIn: parent
> -+                    text: qsTr("NixOS is fully open source, but it also provides software packages with unfree licenses. By default unfree packages are not allowed, but you can enable it here. If you check this box, software installed might have additional End User License Agreements (EULAs) attached. If not enabled, some hardware might not work fully when no suitable open source drivers are available.
> ")
> ++                    text: qsTr("NixOS is fully open source, but it also provides optional software packages that do not respect user freedom and are not open source. By default such unfree packages are not allowed, but you can enable it here. If you check this box, you agree that unfree software may be installed which might have additional End User License Agreements (EULAs) that you need to agree to. If not enabled, some hardware (particularly Nvidia GPUs and some WiFi chips) might not work or not work optimally.
> ")

> I don't think the installer installs unfree software _at all_, even with this checked. It should say that checking this box _allows you to add unfree software of your choice after installation_, and perhaps that it is up to you to determine the license restrictions of that software.

I'm not sure whether that's the case.

For some context: I only saw this screen in a screenshot and thought to myself: "Hm, that's a little unclear.". I've never used the graphical installer. I can imagine it might perhaps add proprietary drivers if detected though? Perhaps @vlinkz could share some insight here.
