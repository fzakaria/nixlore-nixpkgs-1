From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: 3.0.10.1567 -> 4.0.0.748
Date: Mon, 01 Jan 2024 18:06:06 +0000
Message-ID: <278050.c1873422700@nixpkgs.nixlore.dev>
In-Reply-To: <278050@nixpkgs.nixlore.dev>
References: <278050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278050#issuecomment-1873422700
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I have this working now, using the `dotnet-runtime` to run the DLL, and adding the necessary runtime dependencies (`ffmpeg`, as suggested, plus `icu` and `openssl`). And I applied the `inherit hash` suggestion too. So this feels in reasonable shape to me now.

I also added a release note to flag the potential config issue, and rebased against `master`.
