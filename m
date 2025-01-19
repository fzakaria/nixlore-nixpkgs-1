From: "cottand" <cottand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monitorcontrol: 4.2.0 -> 4.3.3
Date: Sun, 19 Jan 2025 13:40:27 +0000
Message-ID: <373444.c2600866619@nixpkgs.nixlore.dev>
In-Reply-To: <373444@nixpkgs.nixlore.dev>
References: <373444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373444#issuecomment-2600866619
X-GitHub-Login: cottand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kashw2 you ticked 'built on platform' for `aarch64-darwin` - can you confirm that the build passed on your machine? I find it worrying that it would on yours but not on mine.

Otherwise I have opened https://github.com/NixOS/nixpkgs/pull/375061 which fixes this by not using `7zz`.
