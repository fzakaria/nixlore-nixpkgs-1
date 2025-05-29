From: "hideyosh1" <hideyosh1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus: can't open trash:///
Date: Thu, 29 May 2025 22:19:22 +0000
Message-ID: <412131.c2920710316@nixpkgs.nixlore.dev>
In-Reply-To: <412131@nixpkgs.nixlore.dev>
References: <412131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412131#issuecomment-2920710316
X-GitHub-Login: hideyosh1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it somehow magically resolved itself... i'm not sure what sparked this change. however, before it resolved, systemctl --user status gvfs-daemon.service was running "correctly" i think. thanks anyway.!!!
