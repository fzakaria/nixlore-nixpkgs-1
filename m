From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix cross compilation for non-emulatable platforms
Date: Wed, 05 Mar 2025 19:54:19 +0000
Message-ID: <384413.c2701925039@nixpkgs.nixlore.dev>
In-Reply-To: <384413@nixpkgs.nixlore.dev>
References: <384413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384413#issuecomment-2701925039
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An additional data point: I finally deployed a real application (immich) with node built cross for FreeBSD, and it works perfectly. There are some more patches coming in a separate PR for npm stuff, but it is definitely working without issue.
