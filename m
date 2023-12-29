From: "mgttlinger" <mgttlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: urbackup-client usage
Date: Fri, 29 Dec 2023 06:03:51 +0000
Message-ID: <277101.c1871751755@nixpkgs.nixlore.dev>
In-Reply-To: <277101@nixpkgs.nixlore.dev>
References: <277101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277101#issuecomment-1871751755
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I have no idea how to configure or patch urbackup to look for its files outside of the nix store. A potential solution could be to use an FHSUserenv but that would still leave the "not configured" issue. I skimmed through the urbackup documentation but didn't see how to configure the thing.
