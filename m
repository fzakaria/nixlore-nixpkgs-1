From: "dragospe" <dragospe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailwindcss_4: add `watchman` run-time dependency
Date: Wed, 30 Apr 2025 19:08:23 +0000
Message-ID: <402874.c2843014803@nixpkgs.nixlore.dev>
In-Reply-To: <402874@nixpkgs.nixlore.dev>
References: <402874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402874#issuecomment-2843014803
X-GitHub-Login: dragospe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it’s reasonable to add such if there are benefits to using watchman, maybe for large repos? Feel free to amend/reopen in that case.

Actually, since the bug seems to be in `parcel`, and it seems we're just grabbing binaries here, I think it makes more sense to wait.
