From: "novamondal" <novamondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KiCad Error/Crash when saving Symbol or Footprint Libraries
Date: Sun, 21 Dec 2025 02:38:28 +0000
Message-ID: <347150.c3678379136@nixpkgs.nixlore.dev>
In-Reply-To: <347150@nixpkgs.nixlore.dev>
References: <347150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347150#issuecomment-3678379136
X-GitHub-Login: novamondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone else having the same issue, I was able to get around it by going into kicad's config directory (in my case ~/.config/kicad/9.0) and adding write permissions to design-block-lib-table, fp-lib-table, and sym-lib-table. After adding write permissions the error in Kicad went away and I was able to add global symbol and footprint libraries through the menu options like normal
