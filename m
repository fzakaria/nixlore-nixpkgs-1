From: "carlthome" <carlthome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puredata: 0.54-1 -> 0.55-2
Date: Mon, 21 Apr 2025 16:28:20 +0000
Message-ID: <399548.c2818947509@nixpkgs.nixlore.dev>
In-Reply-To: <399548@nixpkgs.nixlore.dev>
References: <399548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399548#issuecomment-2818947509
X-GitHub-Login: carlthome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome that you're fixing this!

For macOS support, I had to use nixpkgs's portmidi instead of the puredata vendored, and to stop building for multi-platform: https://github.com/NixOS/nixpkgs/pull/400553
