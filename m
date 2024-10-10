From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/gerrit: Drop dead hook to LFS plugin
Date: Thu, 10 Oct 2024 23:08:29 +0000
Message-ID: <347660.c2406192700@nixpkgs.nixlore.dev>
In-Reply-To: <347660@nixpkgs.nixlore.dev>
References: <347660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347660#issuecomment-2406192700
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My main concern is really just that false-positive errors end up in the logs and confuse the developer / reader. I'm fine as long as someone maintains the URLs. But yeah, I like the idea to split things up a bit, that one test case just tests if Gerrit works in general and others do additional stuff.
