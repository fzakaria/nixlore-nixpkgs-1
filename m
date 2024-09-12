From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Thu, 12 Sep 2024 12:14:50 +0000
Message-ID: <308097.c2346124268@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2346124268
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [ALVR 20.11.0](https://github.com/alvr-org/ALVR/releases/tag/v20.11.0) released

The changelog mentions it fixes NVENC errors when using HEVC. Perhaps this fixes our hardware encoding problems on NVidia (when not using nvenc) too, might be worth checking out
