From: "Iorvethe" <Iorvethe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No notification to browse camera on KDE with `kdePackages.kamera` installed
Date: Sun, 07 Jul 2024 11:32:29 +0000
Message-ID: <325077.c2212417334@nixpkgs.nixlore.dev>
In-Reply-To: <325077@nixpkgs.nixlore.dev>
References: <325077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325077#issuecomment-2212417334
X-GitHub-Login: Iorvethe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if the problem is here or upstream, but with the command line tool `gphoto2`, which is used by `kamera`, I have access to the contents and I can download them. I will use it in the meantime, but an integration in dolphin would be much handier.

Upon further testing, I actually have access to `camera:/` if I type it in the address bar in Dolphin or Gwenview, I just expected for it to be in the side bar or to receive a notification upon plugging the camera. So, the KIO worker works, but I still have the following error in the terminal:

```console
kf.kio.core: UDSEntry for '.' not found, creating a default one. Please fix the "kio_kamera" KIO worker.
```

which may be an issue here.
