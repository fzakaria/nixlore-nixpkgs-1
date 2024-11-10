From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scarab: Apply scaling factor in Wayland
Date: Sun, 10 Nov 2024 00:56:05 +0000
Message-ID: <348427.c2466530076@nixpkgs.nixlore.dev>
In-Reply-To: <348427@nixpkgs.nixlore.dev>
References: <348427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348427#issuecomment-2466530076
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only question I have is: are there any automated editorconfig checks that could possibly fail because of the added coverage of .bash files?

Oh, good point! `editorconfig-checker $(find . -name '*.bash')` does find a handful of wrong indentations, that's all. I've fixed those in a [separate PR](https://github.com/NixOS/nixpkgs/pull/354885), and removed the EditorConfig commit from this PR.
