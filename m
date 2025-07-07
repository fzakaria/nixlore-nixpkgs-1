From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] amulet-map-editor: init at 0.10.44
Date: Mon, 07 Jul 2025 21:34:29 +0000
Message-ID: <405548.c3046583000@nixpkgs.nixlore.dev>
In-Reply-To: <405548@nixpkgs.nixlore.dev>
References: <405548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405548#issuecomment-3046583000
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you'd need to carefully look which project do and don't include a LICENSE file with the amulet license in it. If it doesn't it should be changed to `lib.licenses.unfree`, since we cannot truthfully call it "licensed under the amulet license".

For example, `amulet-nbt` is correct with `lib.licenses.amulet`, as it [does have the amulet license in its tree](https://github.com/Amulet-Team/Amulet-NBT/blob/5.0/LICENSE)

> I looked at https://github.com/NixOS/nixpkgs/pull/422452 and there seem to be other issues I haven't encountered myself that would need fixing, but I could work with @erkingoksuu on a following PR to add his fixes.

I wouldn't do that. Because that PR was closed for a reason. I have no idea if those changes that were deemed as "required" by the LLM are actually needed. It would be much better if a human looked at it instead... Happy to help though if you need it (I would need some leads on what's wrong with the package as of now but I think that goes without saying).
