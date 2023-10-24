From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] buildFHSEnv: disable security features by default
Date: Tue, 24 Oct 2023 06:46:31 +0000
Message-ID: <262726.c1776622519@nixpkgs.nixlore.dev>
In-Reply-To: <262726@nixpkgs.nixlore.dev>
References: <262726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262726#issuecomment-1776622519
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why would people rely on the security features added in NixOS 23.05? They weren't advertized in the release notes. 

It's pretty weak, but essentially: this affects someone that have looked at the source, decided to use `buildFHSEnv` to (somewhat) isolate an untrusted application, but without explicitely enabling (unshareIPC, unsharePID, etc.).

> The release notes made it sound like the transition was backward compatible, and that users should report bugs if that wasn't true. And there were bugs, and this PR makes up for that broken promise (AFAICS).

I'm not opposed, I just think this is coming a bit late, but it should be fine.
