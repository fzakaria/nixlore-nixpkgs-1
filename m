From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg-livepeer: init at 7.0.1; livepeer: 0.5.20 -> 0.8.0
Date: Sat, 09 Nov 2024 04:23:05 +0000
Message-ID: <354396.c2466039313@nixpkgs.nixlore.dev>
In-Reply-To: <354396@nixpkgs.nixlore.dev>
References: <354396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354396#issuecomment-2466039313
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy The newest livepeer need their self ffmpeg. These are patch from upstream https://github.com/livepeer/FFmpeg/pull/32. Another solution is just apply patch.  The function `avfilter_compare_sign_bypath` and so on is only available here
