From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyprlock: 0.60 -> 0.6.1; hyprwayland-scanner: 0.4.2 -> 0.4.4
Date: Wed, 01 Jan 2025 09:33:16 +0000
Message-ID: <369277.c2566928433@nixpkgs.nixlore.dev>
In-Reply-To: <369277@nixpkgs.nixlore.dev>
References: <369277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369277#issuecomment-2566928433
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't build without the [hyprwayland-scanner version bump](https://github.com/hyprwm/hyprlock/blob/836dbfbb136a76e786c1850b28be29a42c35507e/CMakeLists.txt#L60).
