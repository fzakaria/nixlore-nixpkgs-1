From: "nozwock" <nozwock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packet: 0.3.4 -> 0.4.0
Date: Thu, 12 Jun 2025 01:32:06 +0000
Message-ID: <415244.c2964712150@nixpkgs.nixlore.dev>
In-Reply-To: <415244@nixpkgs.nixlore.dev>
References: <415244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415244#issuecomment-2964712150
X-GitHub-Login: nozwock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For [0.5.0](https://github.com/nozwock/packet/releases/tag/0.5.0), keep in mind this commit nozwock/packet@dc5924c6e8d1ce83674b28dde1d93b1039cee2e6

Oh, and maybe [this](https://github.com/nozwock/packet?tab=readme-ov-file#plugin-requirements) as well.

Perhaps I should make hotfix tagged release in cases (build fixes) like this? Something like `0.5.0-1` or `0.5.0-hotfix1`...

Although I don't think this will fail the build here since there doesn't seem to be any appstream validation check in-place.
