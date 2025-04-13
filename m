From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mumble: crash on launch (missing paths/libs?)
Date: Sun, 13 Apr 2025 18:49:21 +0000
Message-ID: <392992.c2800074805@nixpkgs.nixlore.dev>
In-Reply-To: <392992@nixpkgs.nixlore.dev>
References: <392992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392992#issuecomment-2800074805
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It showed up now because we bumped PipeWire, and that enabled https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/24bcacc6195ffbf8e40c9ea1374eb6666252eadc#ddf944f7b061f49f98c4de932a59d8238e538c2d_44_45 that by default, etc. etc.

Also, I had help from k900 :) He figured out it was rtkit. I'm not sure what we can really do, but wait for upstream to have a verdict on it :)
