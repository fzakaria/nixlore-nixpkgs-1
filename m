From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: replace 'text' with structured PAM rules
Date: Sun, 04 Jan 2026 12:09:25 +0000
Message-ID: <420889.c3708029752@nixpkgs.nixlore.dev>
In-Reply-To: <420889@nixpkgs.nixlore.dev>
References: <420889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420889#issuecomment-3708029752
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, replacing strings with structured data is always welcome. But this is a rather large change, so it's hard to review. Would it be possible to include tests beyond `pam-file-contents` to verify that there's been no change of _any_ of the rules from the target branch? Or could you provide commands to easily compare the complete before and after?
