From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox: remove redundant policy
Date: Tue, 15 Apr 2025 11:40:26 +0000
Message-ID: <398811.c2804759865@nixpkgs.nixlore.dev>
In-Reply-To: <398811@nixpkgs.nixlore.dev>
References: <398811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398811#issuecomment-2804759865
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And for me, the latter (which was mostly empty) completely overrode the former:

Yes, because it's the system-wide policy. It should override the former. This is how it should work.
