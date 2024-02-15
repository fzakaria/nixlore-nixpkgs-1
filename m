From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordic: pkg installs plasma styles to the wrong directory
Date: Thu, 15 Feb 2024 11:44:58 +0000
Message-ID: <288963.c1945933412@nixpkgs.nixlore.dev>
In-Reply-To: <288963@nixpkgs.nixlore.dev>
References: <288963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288963#issuecomment-1945933412
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure of that? Kde is not my main DE. But ...
- why the author provides the sub directory with the name `look-and-feel`?
- looking at the `share/plasma/look-and-feel` directories provided by other packages, one can find similar file contents:
  ```console
  $ find -L /run/current-system/sw/share/plasma/look-and-feel/ -name contents -or -name metadata.desktop
  /run/current-system/sw/share/plasma/look-and-feel/com.github.varlesh.materia-light/contents
  /run/current-system/sw/share/plasma/look-and-feel/com.github.varlesh.materia-light/metadata.desktop
  /run/current-system/sw/share/plasma/look-and-feel/org.kde.breezedark.desktop/contents
  /run/current-system/sw/share/plasma/look-and-feel/Nordic/contents
  /run/current-system/sw/share/plasma/look-and-feel/Nordic/metadata.desktop
  /run/current-system/sw/share/plasma/look-and-feel/org.kde.breeze.desktop/contents
  /run/current-system/sw/share/plasma/look-and-feel/Nordic-darker/contents
  /run/current-system/sw/share/plasma/look-and-feel/Nordic-darker/metadata.desktop
  /run/current-system/sw/share/plasma/look-and-feel/com.github.varlesh.arc-dark/contents
  /run/current-system/sw/share/plasma/look-and-feel/com.github.varlesh.arc-dark/metadata.desktop
  /run/current-system/sw/share/plasma/look-and-feel/org.kde.oxygen/contents
  /run/current-system/sw/share/plasma/look-and-feel/org.kde.oxygen/metadata.desktop
  /run/current-system/sw/share/plasma/look-and-feel/Utterly-Nord/contents
  /run/current-system/sw/share/plasma/look-and-feel/Utterly-Nord/metadata.desktop
  /run/current-system/sw/share/plasma/look-and-feel/com.github.varlesh.materia-dark/contents
  /run/current-system/sw/share/plasma/look-and-feel/com.github.varlesh.materia-dark/metadata.desktop
  /run/current-system/sw/share/plasma/look-and-feel/com.github.vinceliuice.WhiteSur/contents
  /run/current-system/sw/share/plasma/look-and-feel/com.github.vinceliuice.WhiteSur/metadata.desktop
  /run/current-system/sw/share/plasma/look-and-feel/org.kde.breezetwilight.desktop/contents
  /run/current-system/sw/share/plasma/look-and-feel/com.github.varlesh.arc-darker/contents
  /run/current-system/sw/share/plasma/look-and-feel/com.github.varlesh.arc-darker/metadata.desktop
  /run/current-system/sw/share/plasma/look-and-feel/Nordic-bluish/contents
  /run/current-system/sw/share/plasma/look-and-feel/Nordic-bluish/metadata.desktop
  /run/current-system/sw/share/plasma/look-and-feel/com.github.vinceliuice.WhiteSur-dark/contents
  /run/current-system/sw/share/plasma/look-and-feel/com.github.vinceliuice.WhiteSur-dark/metadata.desktop
  /run/current-system/sw/share/plasma/look-and-feel/com.github.varlesh.arc/contents
  /run/current-system/sw/share/plasma/look-and-feel/com.github.varlesh.arc/metadata.desktop
  /run/current-system/sw/share/plasma/look-and-feel/Utterly-Nord-light/contents
  /run/current-system/sw/share/plasma/look-and-feel/Utterly-Nord-light/metadata.desktop
  /run/current-system/sw/share/plasma/look-and-feel/com.github.vinceliuice.WhiteSur-alt/contents
  /run/current-system/sw/share/plasma/look-and-feel/com.github.vinceliuice.WhiteSur-alt/metadata.desktop
  /run/current-system/sw/share/plasma/look-and-feel/com.github.varlesh.materia/contents
  /run/current-system/sw/share/plasma/look-and-feel/com.github.varlesh.materia/metadata.desktop
  /run/current-system/sw/share/plasma/look-and-feel/Utterly-Nord-solid/contents
  /run/current-system/sw/share/plasma/look-and-feel/Utterly-Nord-solid/metadata.desktop
  /run/current-system/sw/share/plasma/look-and-feel/Utterly-Nord-light-solid/contents
  /run/current-system/sw/share/plasma/look-and-feel/Utterly-Nord-light-solid/metadata.desktop
  /run/current-system/sw/share/plasma/look-and-feel/Dracula/contents
  /run/current-system/sw/share/plasma/look-and-feel/Dracula/metadata.desktop
  ````
