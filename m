From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] godot_4{,-mono}: 4.3-stable -> 4.4-stable
Date: Tue, 04 Mar 2025 16:06:08 +0000
Message-ID: <387031.c2698175011@nixpkgs.nixlore.dev>
In-Reply-To: <387031@nixpkgs.nixlore.dev>
References: <387031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387031#issuecomment-2698175011
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is totally broken at the moment.  The update script doesn't work with the `commitHash` thing.  I'm going to see if I can get rid of that or use `leaveDotGit`.
