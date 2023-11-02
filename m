From: "materusPL" <materusPL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-studio: Temporal AQ not supported
Date: Thu, 02 Nov 2023 19:33:37 +0000
Message-ID: <265075.c1791429949@nixpkgs.nixlore.dev>
In-Reply-To: <265075@nixpkgs.nixlore.dev>
References: <265075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265075#issuecomment-1791429949
X-GitHub-Login: materusPL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looking at error 
```
[h264_nvenc @ 0x4a47100] Temporal AQ not supported
[h264_nvenc @ 0x4a47100] No capable devices found
```
It looks to me it's nvenc / driver related. I don't have access to any legacy card so can't really check that.
I guess you could check if it's nvenc problem by trying to encode something with ffmpeg. But since obs is using ffmpeg I guess it will give same error.
