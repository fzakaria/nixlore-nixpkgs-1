From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: fix build
Date: Sat, 12 Oct 2024 16:28:49 +0000
Message-ID: <348095.c2408618592@nixpkgs.nixlore.dev>
In-Reply-To: <348095@nixpkgs.nixlore.dev>
References: <348095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348095#issuecomment-2408618592
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for the patch is in the patch name, which is better than a comment because it also shows up in build output.  It will be obvious when it can be removed because it is a backport, so it will produce a previously applied diff error when upgrading to a version that contains the patch.
