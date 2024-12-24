From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: support `doas`
Date: Tue, 24 Dec 2024 10:24:02 +0000
Message-ID: <366527.c2560954731@nixpkgs.nixlore.dev>
In-Reply-To: <366527@nixpkgs.nixlore.dev>
References: <366527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366527#issuecomment-2560954731
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well yes, --use-remote-***sudo*** isn't going to work if you have no sudo.

This is a feature request, not a bug. If a shim already exists, I don't really see all that much point in adding complexity here however?
