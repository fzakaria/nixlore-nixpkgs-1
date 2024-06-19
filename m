From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libimobiledevice: 1.3.0-date=2023-04-30 -> 1.3.0-unstable-2024-05-20, libimobiledevice-glue: 1.2.0 -> 1.3.0
Date: Wed, 19 Jun 2024 16:23:36 +0000
Message-ID: <320999.c2179082083@nixpkgs.nixlore.dev>
In-Reply-To: <320999@nixpkgs.nixlore.dev>
References: <320999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320999#issuecomment-2179082083
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As per your comment earlier, doesn't that mean I should move `preAutoreconf` to before `nativeBuildInputs` and `output` to just before `meta` in `libimobiledevice-glue` then?

Yes, it will be the same.
