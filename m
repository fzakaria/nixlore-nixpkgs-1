From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_Update_code-cursor_to_version_0.47.9,_including?= =?utf-8?q?_new_download_URLs_and=E2=80=A6?=
Date: Wed, 26 Mar 2025 19:48:42 +0000
Message-ID: <393308.r2718435749@nixpkgs.nixlore.dev>
In-Reply-To: <393308@nixpkgs.nixlore.dev>
References: <393308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393308#pullrequestreview-2718435749
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for building this. Unfortunately, they have changed their build system, filenames, download URLs, and AppImage structure. They're also shipping different versions for Linux and MacOS (we can't publish multiple versions in a derivation). 

I've been talking with the Cursor team for nearly a month and we're very close to shipping an update that handles everything above. (See #392555)
