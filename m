From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lektor: 3.4.0b8 -> 3.4.0b12
Date: Thu, 16 May 2024 08:43:57 +0000
Message-ID: <311756.c2114527062@nixpkgs.nixlore.dev>
In-Reply-To: <311756@nixpkgs.nixlore.dev>
References: <311756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311756#issuecomment-2114527062
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tests/demo-project/content/icc-profile-test/{LICENSE,license}.txt` cause a hash mismatch on case-insensitive file systems. I'll see what I can do.
