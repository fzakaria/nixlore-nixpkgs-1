From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clamtk: crashes due to missing icon files
Date: Mon, 20 Nov 2023 08:16:36 +0000
Message-ID: <268203.c1818430545@nixpkgs.nixlore.dev>
In-Reply-To: <268203@nixpkgs.nixlore.dev>
References: <268203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268203#issuecomment-1818430545
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched my DE over to LxQt and everything worked for me.
Basically the error is between the program logic (it shouldn't crash if it can't find icon files) and your DE set-up (it should provide the correct icon files). It's not a packaging error as far as I can tell. So you could try either: 1. messing around with your DE settings, 2. trying another DE and / or 3. filing a bug report upstream to clamtk. 

![Screenshot_20231120_081054](https://github.com/NixOS/nixpkgs/assets/18430320/281e2d74-19d3-4c69-a84f-c1c464c12c2c)
