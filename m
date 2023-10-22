From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] buildFHSEnv: disable security features by default
Date: Sun, 22 Oct 2023 23:03:20 +0000
Message-ID: <262726.r1691509034@nixpkgs.nixlore.dev>
In-Reply-To: <262726@nixpkgs.nixlore.dev>
References: <262726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262726#pullrequestreview-1691509034
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really a fan of backporting things like this. Eventhough it is intended as a bugfix, this might break people's setup. I'd rather have their setup break with the next release.
