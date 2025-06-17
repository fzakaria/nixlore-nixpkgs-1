From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/avahi-daemon: add dependency to ensure `/run/avahi-daemon` is created before socket activation
Date: Tue, 17 Jun 2025 20:19:30 +0000
Message-ID: <417635.c2981720442@nixpkgs.nixlore.dev>
In-Reply-To: <417635@nixpkgs.nixlore.dev>
References: <417635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417635#issuecomment-2981720442
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not use RuntimeDirectory= instead of tmpfiles? The former is inherently tied to the service lifetime, which generally seem like a better option to me.
