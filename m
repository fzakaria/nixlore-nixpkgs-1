From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quirc: drop SDL dependency
Date: Wed, 12 Mar 2025 19:25:46 +0000
Message-ID: <389124.c2718890419@nixpkgs.nixlore.dev>
In-Reply-To: <389124@nixpkgs.nixlore.dev>
References: <389124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389124#issuecomment-2718890419
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the whole point of this is drop the SDL1 dependency going into ffmpeg

Am I missing something? This should not be in ffmpeg, only ffmpeg-full. We don't really care about a little closure bloat in ffmpeg-full; that's the whole point.

Dropping old crufty demos that rely on SDL1 seems like a good idea regardless though.
