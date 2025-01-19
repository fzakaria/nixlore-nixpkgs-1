From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh: tweak for autoupdate
Date: Sun, 19 Jan 2025 03:26:49 +0000
Message-ID: <374209.c2600577405@nixpkgs.nixlore.dev>
In-Reply-To: <374209@nixpkgs.nixlore.dev>
References: <374209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374209#issuecomment-2600577405
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't have expected mirrord updateScript to work with the bot. My usual recommendation is to not use a custom updateScript unless absolutely necessary and for mongosh I don't believe it is needed.
