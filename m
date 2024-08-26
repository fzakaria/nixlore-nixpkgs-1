From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filesystems: fix values with spaces or tabs in their name
Date: Mon, 26 Aug 2024 07:19:16 +0000
Message-ID: <336817.r2259964277@nixpkgs.nixlore.dev>
In-Reply-To: <336817@nixpkgs.nixlore.dev>
References: <336817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336817#pullrequestreview-2259964277
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch. Consider adding a test that would check if filesystem mount with space in its path mounts properly.
