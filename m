From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Wed, 01 Nov 2023 19:59:17 +0000
Message-ID: <264621.c1789587834@nixpkgs.nixlore.dev>
In-Reply-To: <264621@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#issuecomment-1789587834
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that, while you are expected to do reasonable QA on your own, your PR does not have to be perfect. If we find out later that this breaks something unforseen, we can always revert it again (or otherwise fix it). That's one of the purposes of the unstable channel.

Obviously we'd prefer not to have to do that but it wouldn't be the end of the world either.
