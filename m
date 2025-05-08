From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] gnome48Extensions: init
Date: Thu, 08 May 2025 21:16:01 +0000
Message-ID: <403591.c2864333983@nixpkgs.nixlore.dev>
In-Reply-To: <403591@nixpkgs.nixlore.dev>
References: <403591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403591#issuecomment-2864333983
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took the liberty to force push https://github.com/NixOS/nixpkgs/compare/b642b9d307f928e60dce0e57284011235ab04710..752f12cec68a73faf6e8913fc319971e4e4a65bd with the fixes.

Additionally, I have:

- Split the commits even further as I reviewed them. Included reasoning behind the changes according to my best understanding.
- Formatted the code with black, which is another validation we have not done for a while. Also added it to the comment at the top.
- Replaced `Optional[T]` with more modern `T | None`.
- Moved the body of entry point into `main` function.
- Removed redundant `list` in `sorted(list(…))`.
- Renamed `k` and `v` in list comprehensions to a more meaningful name.
- Added return types to tests.
