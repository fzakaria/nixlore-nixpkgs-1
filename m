From: "xdHampus" <xdHampus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After update to 23.11 audio input exhibits weird behaviour
Date: Fri, 19 Jan 2024 01:27:33 +0000
Message-ID: <275431.c1899488163@nixpkgs.nixlore.dev>
In-Reply-To: <275431@nixpkgs.nixlore.dev>
References: <275431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275431#issuecomment-1899488163
X-GitHub-Login: xdHampus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> in #271847 @kquote03 suggested deleting `~/.config/systemd/`; that worked for me.

Just tested this and deleting `~/.config/systemd/` also solved it for me, thanks!
