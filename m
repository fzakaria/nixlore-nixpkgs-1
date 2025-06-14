From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-bin: alias to librewolf
Date: Sat, 14 Jun 2025 15:49:26 +0000
Message-ID: <416711.c2972842666@nixpkgs.nixlore.dev>
In-Reply-To: <416711@nixpkgs.nixlore.dev>
References: <416711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416711#issuecomment-2972842666
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In an ideal world, we'd have a "developer bin package" just intended for testing, but not actually exposed to users. E.g. wrapping the appimage, or reusing the package that is being removed here (based on patchelf). 

I removed the whole package but if some of you prefer we can move it under the `librewolf` package and make it accessible via a `passthru` attribute.
