From: "bvngee" <bvngee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KiCad Error/Crash when saving Symbol or Footprint Libraries
Date: Tue, 08 Oct 2024 20:26:37 +0000
Message-ID: <347150.c2400758191@nixpkgs.nixlore.dev>
In-Reply-To: <347150@nixpkgs.nixlore.dev>
References: <347150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347150#issuecomment-2400758191
X-GitHub-Login: bvngee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you also follow https://forum.kicad.info/t/creating-a-new-footprint-library/9088? 

I believe so; I placed the symbol library I wanted to add in ~/dev/projects/my-symbols, and added that exact path to the global library table. I don't believe this is the issue though, since even without adding those symbols the menu still causes the error/crash when pressing Ok.

> You sis not specify how you installed it. E.g. via `environment.systemPackages`? 

Good point - the first time I used home manager's `home.packages`, and the second time I used `nix profile install`. Lmk if I should try something else!
