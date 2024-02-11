From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.9.12 -> 1.9.13
Date: Sun, 11 Feb 2024 19:29:29 +0000
Message-ID: <287512.c1937846357@nixpkgs.nixlore.dev>
In-Reply-To: <287512@nixpkgs.nixlore.dev>
References: <287512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287512#issuecomment-1937846357
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow up in #288122. This option being exposed clearly led to confusion - the remote `fwupd-tests` is not `lvfs-testing` and never served any purpose for real physical hardware. I am opposed to advising people to switch to `TestDevices`, as that perpetuates confusing behaviour and end user use of internal test functionality.
