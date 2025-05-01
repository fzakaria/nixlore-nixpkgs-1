From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: update derivation hashes
Date: Thu, 01 May 2025 18:53:44 +0000
Message-ID: <403390.c2845494607@nixpkgs.nixlore.dev>
In-Reply-To: <403390@nixpkgs.nixlore.dev>
References: <403390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403390#issuecomment-2845494607
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is academic, but I wonder: how could the package even build between https://github.com/NixOS/nixpkgs/pull/403110 and this PR? See https://github.com/NixOS/nixpkgs/pull/403110#issuecomment-2845451039 for a record of how it behaved.

How could Nix even find the file with the old hash if it was provided with the new tag, and thus presumably used a new URL?
