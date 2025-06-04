From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmp-library: init at 3.0.0
Date: Wed, 04 Jun 2025 02:27:44 +0000
Message-ID: <405747.c2938110915@nixpkgs.nixlore.dev>
In-Reply-To: <405747@nixpkgs.nixlore.dev>
References: <405747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405747#issuecomment-2938110915
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @normalcea for your detailed review!

I’d prefer to keep the current official description, as it doesn’t violate the [nixpkgs contribution conventions]() and clearly reflects the library’s purpose and name.

Also, I noticed that the package uses [an MIT-style license](https://github.com/pmp-library/pmp-library?tab=License-1-ov-file), which isn’t [currently reflected in nixpkgs](https://github.com/NixOS/nixpkgs/blob/9c6b20ddc8c8dbebbf615ca0a6defc2ed9dc6d12/lib/licenses.nix#L924). Should I go ahead and update the license field?
