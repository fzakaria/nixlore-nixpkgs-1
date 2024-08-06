From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ffmpeg: use native rtmp instead of rtmpdump/librtmp?
Date: Tue, 06 Aug 2024 01:32:14 +0000
Message-ID: <332622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332622
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

A while back a person who deleted their GH account sent us ffmpeg maintainers an email after their "~250 lines of POSIX shell" setup with Twitch broke because we have used librtmp/rtmpdump's implementation in ffmpeg-full since 782da363e9774edd6377492403719f7f8bebc7cc.

According to SO users [here](https://stackoverflow.com/questions/65366675/what-is-the-relationship-among-ffmpeg-librtmp-and-rtmpdump) ffmepg has built-in rtmp support and it's better than rtmpdump's.  

I don't really have the means or interest to push this but if anyone wants to and can properly test this, feel free to do so.

cc @jopejoe1 @emilazy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332622
