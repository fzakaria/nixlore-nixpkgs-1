From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opendeck: init at 2.2.1
Date: Wed, 25 Jun 2025 00:38:54 +0000
Message-ID: <358223.c3002249245@nixpkgs.nixlore.dev>
In-Reply-To: <358223@nixpkgs.nixlore.dev>
References: <358223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358223#issuecomment-3002249245
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While Deno itself has already been in Nixpkgs for a while, the problem is that we do not have a reliable way to pre-download dependencies in the format that Deno expects. During the build process we don't have internet access so this needs to be done beforehand in a way that is stable.

Unfortunately Deno's native caching abilities are very brittle and shouldn't be relied upon and we still need a better alternative, which is why this PR still cannot be merged at this moment. See #417591, https://github.com/NixOS/nixpkgs/pull/407434#issuecomment-2979133509.
