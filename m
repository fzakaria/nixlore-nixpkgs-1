From: "CrystalSplitter" <CrystalSplitter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.akregator: Internal Browser Renderer Is Blank/Corrupted
Date: Mon, 05 May 2025 05:11:41 +0000
Message-ID: <404277.c2849932675@nixpkgs.nixlore.dev>
In-Reply-To: <404277@nixpkgs.nixlore.dev>
References: <404277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404277#issuecomment-2849932675
X-GitHub-Login: CrystalSplitter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`kdePackages.kmail` does also have this, so that is consistent with https://bugs.kde.org/show_bug.cgi?id=438345.

```
crystal@seafoam ~>> kmail
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
org.kde.pim.pimcommonactivities: Plasma activities is not running:  1
```

![Image](https://github.com/user-attachments/assets/0208660c-98cb-4cf7-a17e-68fa07b1a3ad)

(It flashes black and white with parts of the background rendered inside the box, fairly normal graphical issue)
