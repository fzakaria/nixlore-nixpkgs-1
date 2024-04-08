From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: exclude patch of removed tests
Date: Mon, 08 Apr 2024 11:06:39 +0000
Message-ID: <302544.c2042465662@nixpkgs.nixlore.dev>
In-Reply-To: <302544@nixpkgs.nixlore.dev>
References: <302544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302544#issuecomment-2042465662
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teutat3s @yu-re-ka this fixes the immediate build failure, but a long-term fix would probably be waiting to remove the test files _after_ patches are applied. I'm not familiar enough with the structure of the package to figure out how to do that right now though, so it's just something to consider for the future.
