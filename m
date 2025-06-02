From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphone recording does not work, possibly due to no mkv support in mediastreamer2
Date: Mon, 02 Jun 2025 05:24:11 +0000
Message-ID: <292373.c2928842230@nixpkgs.nixlore.dev>
In-Reply-To: <292373@nixpkgs.nixlore.dev>
References: <292373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292373#issuecomment-2928842230
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like it is still an issue in nix 25.05

```
2025-06-02 14:59:49:230 [linphone/qt] MESSAGE QT: "Start recording call:" CallModel(0x1bbff2a0)
2025-06-02 14:59:49:230 [linphone/liblinphone] MESSAGE MS2AudioStream::startRecording(): output file /home/brian/Documents/linphone/captures/2025-06-02_14-59-39_1004_1005.mkv
2025-06-02 14:59:49:230 [linphone/mediastreamer] ERROR Cannot record in mkv format, not supported in this build.
```
