From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rio: 0.1.15 -> 0.1.16
Date: Fri, 27 Sep 2024 10:26:37 +0000
Message-ID: <344751.c2378957981@nixpkgs.nixlore.dev>
In-Reply-To: <344751@nixpkgs.nixlore.dev>
References: <344751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344751#issuecomment-2378957981
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does look like the passthru tests could be made to be a bit more robust by making the nixos test only apply when the host platform is Linux so it doesn’t fail in ofborg for Darwin platforms (the Kitty derivation does this, for example), but I’m not sure that should be required in this PR since I was able to verify that the terminal is functional on Darwin and there’s no regression in the passthru behavior from before this PR.
