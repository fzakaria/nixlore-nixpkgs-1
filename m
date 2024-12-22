From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mautrix: declares dep on olm as optional but depends unconditionally
Date: Sun, 22 Dec 2024 00:07:27 +0000
Message-ID: <336052.c2558274394@nixpkgs.nixlore.dev>
In-Reply-To: <336052@nixpkgs.nixlore.dev>
References: <336052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336052#issuecomment-2558274394
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of NixOS 24.11, `mautrix-signal` still seems to require `olm`, see comments here:

https://github.com/NixOS/nixpkgs/pull/337571/files#diff-ee35d03b308f7960d553be540b87696bb05b8cdc6d83f335af7bd3643de43087
