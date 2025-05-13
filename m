From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owl-compositor: fix XDG_RUNTIME_DIR not set on darwin
Date: Tue, 13 May 2025 17:08:57 +0000
Message-ID: <406794.c2877326848@nixpkgs.nixlore.dev>
In-Reply-To: <406794@nixpkgs.nixlore.dev>
References: <406794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406794#issuecomment-2877326848
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, I don't think specifying `XDG_RUNTIME_DIR` internally for Owl makes sense, though? Do you really get a window when launching any Wayland application?
