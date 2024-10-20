From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calamares: improve unfree check box description
Date: Sun, 20 Oct 2024 03:32:33 +0000
Message-ID: <349447.rc1807598714@nixpkgs.nixlore.dev>
In-Reply-To: <349447.patch.742169ba7fd3@nixpkgs.nixlore.dev>
References: <349447@nixpkgs.nixlore.dev> <349447.patch.742169ba7fd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349447#discussion_r1807598714
X-GitHub-Login: Aleksanaa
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
> ++                    text: qsTr("NixOS is fully open source, but it also provides optional software packages that do not respect user freedom and are commonly not open source. By default such "unfree" packages are not allowed, but you can enable it here. If you check this box, you agree that unfree software may be installed which might have additional End User License Agreements (EULAs) that you need to agree to. If not enabled, some hardware (notably Nvidia GPUs and some WiFi chips) might not work or not work optimally.
> ")

```suggestion
+                    text: qsTr("NixOS is fully open source, but it also provides optional software packages that do not respect users' freedom to run, copy, distribute, study, change and improve the software, and are commonly not open source. By default such "unfree" packages are not allowed, but you can enable it here. If you check this box, you agree that unfree software may be installed which might have additional End User License Agreements (EULAs) that you need to agree to. If not enabled, some hardware (notably Nvidia GPUs and some WiFi chips) might not work or not work optimally.<br/>")
```
https://www.gnu.org/philosophy/free-sw.html

It feels confusing to only mention users' freedom here.
