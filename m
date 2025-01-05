From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runc: 1.1.15 -> 1.3.0
Date: Sun, 05 Jan 2025 14:30:38 +0000
Message-ID: <353610.c2571646096@nixpkgs.nixlore.dev>
In-Reply-To: <353610@nixpkgs.nixlore.dev>
References: <353610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353610#issuecomment-2571646096
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My last comment ist not right. The double-mount is not the reason. I could now reproduce the problem und re-opened the issue on runc, see
https://github.com/opencontainers/runc/issues/4575#issuecomment-2571645243
