From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bite: init at 0.2.1
Date: Thu, 18 Apr 2024 13:58:10 +0000
Message-ID: <304829.c2063933572@nixpkgs.nixlore.dev>
In-Reply-To: <304829@nixpkgs.nixlore.dev>
References: <304829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304829#issuecomment-2063933572
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also the desktop file and background are not installed.

For desktop entry you can use `desktopItems = [ (makeDesktopItem {...}) ]` with `copyDesktopItems`. For icons you can add a background to white or dark icon (See https://stackoverflow.com/questions/2322750/replace-transparency-in-png-image-with-white-background) and place it in `$out/share/pixmaps`.
