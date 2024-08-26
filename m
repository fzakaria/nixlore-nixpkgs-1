From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termusic: 0.9.0 -> 0.9.1, fix build
Date: Mon, 26 Aug 2024 19:57:53 +0000
Message-ID: <334860.c2310973385@nixpkgs.nixlore.dev>
In-Reply-To: <334860@nixpkgs.nixlore.dev>
References: <334860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334860#issuecomment-2310973385
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So with the two patches from upstream master everything seems fine now.
Also I learned that `cargo nextest` is significantly faster (at least 20%) so I think its useful to make use of it..
