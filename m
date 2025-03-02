From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] meson: remove unnecessary stuff
Date: Sun, 02 Mar 2025 21:34:41 +0000
Message-ID: <373812.c2692919179@nixpkgs.nixlore.dev>
In-Reply-To: <373812@nixpkgs.nixlore.dev>
References: <373812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373812#issuecomment-2692919179
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn’t expect removing `pbzx` to cause a rebuild in most cases. It’s used in the `fetchsdk` FOD. The only time it would is when the source SDK is uncached.
