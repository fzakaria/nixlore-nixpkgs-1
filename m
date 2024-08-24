From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: fix build on darwin in staging-next
Date: Sat, 24 Aug 2024 15:53:30 +0000
Message-ID: <337028.c2308437615@nixpkgs.nixlore.dev>
In-Reply-To: <337028@nixpkgs.nixlore.dev>
References: <337028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337028#issuecomment-2308437615
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://discourse.nixos.org/t/on-the-future-of-darwin-sdks-or-how-you-can-stop-worrying-and-put-the-sdk-in-build-inputs/50574 :) SDKs will include all the frameworks and overriding the version will just be a matter of `buildInputs = [ apple-sdk_12 ];`. Very excited for that.
