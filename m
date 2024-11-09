From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat: init at 4.0.0.30 (linux), 4.0.0.5 (darwin)
Date: Sat, 09 Nov 2024 22:37:40 +0000
Message-ID: <354355.c2466485491@nixpkgs.nixlore.dev>
In-Reply-To: <354355@nixpkgs.nixlore.dev>
References: <354355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354355#issuecomment-2466485491
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the warning about ldconfig xxx truncated, it seems like the same problem as NixOS/patchelf#44. They appear on my computer, too, but they don't seem to affect using the software.

I didn't encounter the connection reset problem. Could it be your network banned WeChat?
