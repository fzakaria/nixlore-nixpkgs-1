From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] mmctl: 9.11.7 -> 9.11.8
Date: Sat, 25 Jan 2025 07:26:58 +0000
Message-ID: <376596.c2613824333@nixpkgs.nixlore.dev>
In-Reply-To: <376596@nixpkgs.nixlore.dev>
References: <376596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376596#issuecomment-2613824333
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes MMSA-2025-00428, MMSA-2025-00429, and MMSA-2025-00430, which are (likely) a critical level path traversal, and all have the same root cause in the Boards plugin.
