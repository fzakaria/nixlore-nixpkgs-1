From: "cccslater" <cccslater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/soteria: does not work as polkit auth agent
Date: Tue, 04 Feb 2025 12:24:49 +0000
Message-ID: <379104.c2633753099@nixpkgs.nixlore.dev>
In-Reply-To: <379104@nixpkgs.nixlore.dev>
References: <379104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379104#issuecomment-2633753099
X-GitHub-Login: cccslater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I concur. Same error. I know the author changed the registration method last time I reported an issue. The issue turned out to be home manager's sway module missing PATH -- perhaps the registration method should be changed back (or looked at) @imvaskel ?
