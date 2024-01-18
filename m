From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: add gtk4
Date: Thu, 18 Jan 2024 07:09:22 +0000
Message-ID: <277391.c1897922299@nixpkgs.nixlore.dev>
In-Reply-To: <277391@nixpkgs.nixlore.dev>
References: <277391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277391#issuecomment-1897922299
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't the gtk4 requirement be made optional? Otherwise, the default deps become larger.

https://github.com/NixOS/nixpkgs/blob/e5320b98a8a06ca36a68914fcf9e8c70587908f9/pkgs/applications/networking/browsers/chromium/default.nix

I take inspiration from above chromium recipe and it didn't make gtk4 optional for some reason I guess? 

https://github.com/NixOS/nixpkgs/blob/e5320b98a8a06ca36a68914fcf9e8c70587908f9/pkgs/tools/misc/colord-gtk/default.nix
Or, perhaps I can create a withGtk4 flag for this purpose like the above recipe. I'm no expert in browser packaging, which way do you guys think would suit best here?
