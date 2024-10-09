From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waveterm: init at 0.8.7
Date: Wed, 09 Oct 2024 18:54:45 +0000
Message-ID: <345714.c2403123891@nixpkgs.nixlore.dev>
In-Reply-To: <345714@nixpkgs.nixlore.dev>
References: <345714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345714#issuecomment-2403123891
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will take a look. I think maybe a hacky alternative could be to just have a Bash or Python script run `xattr -d com.apple.quarantine` on it, which would remove the warning
