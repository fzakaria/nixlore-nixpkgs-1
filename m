From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chrome 124.0.6367.60 broke Wayland backend
Date: Wed, 24 Apr 2024 13:59:45 +0000
Message-ID: <306471.c2075022049@nixpkgs.nixlore.dev>
In-Reply-To: <306471@nixpkgs.nixlore.dev>
References: <306471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306471#issuecomment-2075022049
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of https://github.com/NixOS/nixpkgs/issues/306010.

Also please note that we (@networkException and I) do not maintain `google-chrome`. We maintain `chromium`.

The only remaining `google-chrome` maintainer is inactive for all I know.

Yes, `google-chrome` inherits the version from `chromium` and we provide hashes for the `google-chrome` src FOD, but that's usually about it.

I don't particular like the fact `google-chrome` inherits the version, but this has been decided way before I joined as maintainer and it arguably safes a lot of time.

In a way, its surprising it worked for as long as it did without any issues.

The one exception being https://github.com/NixOS/nixpkgs/commit/8a3a274c24669c1ecbdafd2aa89dfe809d09898f.

I think I would prefer to have the versions of `google-chrome` and `chromium` independent from one another, but that would need someone, or better a few, to actually maintain `google-chrome`.

Thanks for the bisect though. That's lovely to see. It usually helps a lot but most don't go the extra mile :)

It's just that we already have another issue tracking this.
