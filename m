From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] joplin-desktop: add multiarch update script
Date: Thu, 03 Apr 2025 15:14:51 +0000
Message-ID: <375286.r2740258152@nixpkgs.nixlore.dev>
In-Reply-To: <375286@nixpkgs.nixlore.dev>
References: <375286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375286#pullrequestreview-2740258152
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please replace
```
      install -Dm644 ${appimageContents}/@joplinapp-desktop.desktop $out/share/applications/joplin.desktop
      install -Dm644 ${appimageContents}/@joplinapp-desktop.png $out/share/pixmaps/joplin.png
```
with
```
      install -Dm644 ${appimageContents}/joplin.desktop $out/share/applications/joplin.desktop
      install -Dm644 ${appimageContents}/joplin.png $out/share/pixmaps/joplin.png
```
because of a rename in upstream.

And please update to 3.2.13.

Other changes LGTM.
