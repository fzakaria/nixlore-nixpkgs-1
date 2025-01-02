From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: allow providing a finalAttrs function
Date: Thu, 02 Jan 2025 16:28:12 +0000
Message-ID: <370232.c2568041253@nixpkgs.nixlore.dev>
In-Reply-To: <370232@nixpkgs.nixlore.dev>
References: <370232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370232#issuecomment-2568041253
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to avoid awful diffs, but... here we go. Rewritten everything to pass down finalAttrs to `stdenv.mkDerivation`
