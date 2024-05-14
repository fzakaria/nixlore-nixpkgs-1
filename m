From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BUG: "winegstreamer: failed to create decodebin, are 64-bit GStreamer "base" plugins installed?" Seeing this error with Bottles when running a game
Date: Tue, 14 May 2024 12:31:41 +0000
Message-ID: <311004.c2110094368@nixpkgs.nixlore.dev>
In-Reply-To: <311004@nixpkgs.nixlore.dev>
References: <311004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311004#issuecomment-2110094368
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can someone grab a log with `G_MESSAGES_DEBUG=all` environment variable set and upload as file?

Something weird is probably going on in winegstreamer if that commit caused this behavior
