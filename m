From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wyoming-satellite: init at 1.2.0
Date: Thu, 28 Mar 2024 16:36:53 +0000
Message-ID: <277407.c2025648830@nixpkgs.nixlore.dev>
In-Reply-To: <277407@nixpkgs.nixlore.dev>
References: <277407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277407#issuecomment-2025648830
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What remains here is to set `XDG_RUNTIME_DIR`, and I think a shell script is the only way to determine the UID (e.g. /run/user/1000/) at runtime.
