From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caido: init at 0.29.2
Date: Wed, 29 Nov 2023 16:49:47 +0000
Message-ID: <270664.c1832322277@nixpkgs.nixlore.dev>
In-Reply-To: <270664@nixpkgs.nixlore.dev>
References: <270664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270664#issuecomment-1832322277
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I solved my issue using this environment variable: `WEBKIT_DISABLE_COMPOSITING_MODE=1`. It is [a known issue](https://github.com/tauri-apps/tauri/issues/5143) in tauri, which seems to be due to upstream WebKit.

But the app stills default to X.
