From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mycelium: 0.6.0 -> 0.6.1
Date: Sat, 24 May 2025 08:43:45 +0000
Message-ID: <410367.c2906640592@nixpkgs.nixlore.dev>
In-Reply-To: <410367@nixpkgs.nixlore.dev>
References: <410367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410367#issuecomment-2906640592
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There have been changes in the peers output, but the IP should still be visible. I assume the test is a bit racy, I'll try to add some waiting.
