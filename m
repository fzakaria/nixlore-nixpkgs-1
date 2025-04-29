From: "adamjhf" <adamjhf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailwindcss_4: add `watchman` run-time dependency
Date: Tue, 29 Apr 2025 21:38:30 +0000
Message-ID: <402874.c2840308260@nixpkgs.nixlore.dev>
In-Reply-To: <402874@nixpkgs.nixlore.dev>
References: <402874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402874#issuecomment-2840308260
X-GitHub-Login: adamjhf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`watchman` should not be required and this error can be ignored: https://github.com/tailwindlabs/tailwindcss/discussions/16011

Upstream fix to silence this error in `@parcel/watcher`: https://github.com/parcel-bundler/watcher/pull/198
