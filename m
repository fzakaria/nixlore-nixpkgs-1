From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.mne: 1.9.0 -> 1.9.0-unstable-2025-05-01, unbreak
Date: Sat, 03 May 2025 17:29:03 +0000
Message-ID: <403725.c2848723272@nixpkgs.nixlore.dev>
In-Reply-To: <403725@nixpkgs.nixlore.dev>
References: <403725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403725#issuecomment-2848723272
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> h5io/_h5io.py:885: in _setstate
>     setattr(obj, k, v)
> E   AttributeError: property '_raw_path' of 'PosixPath' object has no setter
> ------------- generated xml file: /build/source/junit-results.xml --------------

The fixed h5io was just merged, so maybe check again.
