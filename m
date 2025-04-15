From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox: remove redundant policy
Date: Tue, 15 Apr 2025 10:52:45 +0000
Message-ID: <398811.c2804647912@nixpkgs.nixlore.dev>
In-Reply-To: <398811@nixpkgs.nixlore.dev>
References: <398811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398811#issuecomment-2804647912
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that file overrode whatever was wrapped with Firefox (like Librewolf's own policies).

It's the system-wide policy, this works as expect. If the user doesn't want system-wide policy, they shouldn't use this.
