From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scarab: Apply scaling factor in Wayland
Date: Tue, 05 Nov 2024 22:16:39 +0000
Message-ID: <348427.c2458252553@nixpkgs.nixlore.dev>
In-Reply-To: <348427@nixpkgs.nixlore.dev>
References: <348427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348427#issuecomment-2458252553
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like we're reproducing this logic. I don't understand why it's not working out of the box.

Same, but this works right now. I'd rather just revert once a more suitable solution is found. I don't know the first thing about Avalonia or how Scarab is built, and I don't have time to work out a better solution.
