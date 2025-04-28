From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdiff3: 1.11.5 -> 1.12.2
Date: Mon, 28 Apr 2025 18:13:58 +0000
Message-ID: <399150.c2836089498@nixpkgs.nixlore.dev>
In-Reply-To: <399150@nixpkgs.nixlore.dev>
References: <399150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399150#issuecomment-2836089498
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what the kf6 state is on darwin - if this it's just kconfig or many other parts of it are not working on darwin. Maybe @K900 has something to say on this?

But in the meantime, we can just build a qt5 variant for use on darwin.

Keep in mind that many other applications are going to be moving this way too.
