From: "5aaee9" <5aaee9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memos: 0.13.2 -> 0.24.2, move to by-name, adopt
Date: Sun, 11 May 2025 13:20:25 +0000
Message-ID: <405121.c2869850055@nixpkgs.nixlore.dev>
In-Reply-To: <405121@nixpkgs.nixlore.dev>
References: <405121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405121#issuecomment-2869850055
X-GitHub-Login: 5aaee9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing on my machine and works well.

BTW I created a patch about make the dataDir args using current working directory. Currently it use the binary dir (In nix store).

[0001-feat-use-working-directory-instand-of-binary-path-in-data-dir.patch](https://github.com/user-attachments/files/20149304/0001-feat-use-working-directory-instand-of-binary-path-in.patch)
