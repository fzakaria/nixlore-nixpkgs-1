From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] judy: make build reproducible by removing timestamps from manpages and LC_UUID on macos
Date: Mon, 07 Apr 2025 08:42:27 +0000
Message-ID: <394620.c2782480382@nixpkgs.nixlore.dev>
In-Reply-To: <394620@nixpkgs.nixlore.dev>
References: <394620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394620#issuecomment-2782480382
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm.. @raboof I believe this is this is the same thing happening in [nyan](https://github.com/NixOS/nixpkgs/issues/389710). I tried to debug this yesterday [#389710](https://github.com/NixOS/nixpkgs/issues/389710) but I haven't made progress on it yet, I think if we can figure out what's causing the hash change in the code signing process then we can fix this along with [libvrt](https://github.com/orgs/NixOS/projects/30/views/10?pane=issue&itemId=102069709&issue=NixOS%7Cnixpkgs%7C310964) and [chirp](https://github.com/orgs/NixOS/projects/30/views/10?pane=issue&itemId=101925880&issue=NixOS%7Cnixpkgs%7C389716)

yes, sounds like it - perhaps we should create an overarching ticket so we can refer to it?
