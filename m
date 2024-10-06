From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chrony: 4.5 -> 4.6.1; move to by-name
Date: Sun, 06 Oct 2024 22:08:19 +0000
Message-ID: <346858.c2395602983@nixpkgs.nixlore.dev>
In-Reply-To: <346858@nixpkgs.nixlore.dev>
References: <346858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346858#issuecomment-2395602983
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Code changes look good but Darwin fails on ofborg.

It works on aarch64-darwin, but not x86_64-darwin.
`sys/timex.h` is missing, it should be there on after macOS 10.13, guessing the SDKs are too old?

Do you know how to change them to something newer if I'm not explicitly using any framework?
