From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixVersions.lix_2_91: init
Date: Thu, 15 Aug 2024 22:11:47 +0000
Message-ID: <334269.c2292360477@nixpkgs.nixlore.dev>
In-Reply-To: <334269@nixpkgs.nixlore.dev>
References: <334269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334269#issuecomment-2292360477
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think that's most likely because this change also fixes the LTO that was accidentally removed in a tree-wide change to, ironically, enable LTO that used to be turned off on macOS but instead mistakenly just removed the line turning it on for lix at all.
