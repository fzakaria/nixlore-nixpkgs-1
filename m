From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lvm2: put the profile scripts into `etc/profile.d`
Date: Mon, 13 Jan 2025 11:45:33 +0000
Message-ID: <373288.c2586887350@nixpkgs.nixlore.dev>
In-Reply-To: <373288@nixpkgs.nixlore.dev>
References: <373288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373288#issuecomment-2586887350
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `profile` is never mentioned in the same file as `lvm2` in the context of `etc/profile` path (but I am trying to run the tests just in case)
