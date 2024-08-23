From: "overtoneblue" <overtoneblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] KDE Gear 24.08
Date: Fri, 23 Aug 2024 21:46:01 +0000
Message-ID: <336548.c2307850492@nixpkgs.nixlore.dev>
In-Reply-To: <336548@nixpkgs.nixlore.dev>
References: <336548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336548#issuecomment-2307850492
X-GitHub-Login: overtoneblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

audiotube gives me a few errors:
Failed to initialize QMediaPlayer "Could not find the videoconvert GStreamer element"
Failed to initialize QAudioOutput "Could not find the audioconvert GStreamer element"

I believe that it also produced these before this was merged, i'm just unsure what exactly is broken. On the readme for the project it notes that qtmultimedia with the gstreamer backend is required, and that's my best guess. The app opens and can browse search for music, but upon starting playback it just stays at 0:00 with no sound.
