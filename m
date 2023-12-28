From: "fleaz" <fleaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neolink: init at unstable-2013-10-28
Date: Thu, 28 Dec 2023 21:47:41 +0000
Message-ID: <277421.c1871509842@nixpkgs.nixlore.dev>
In-Reply-To: <277421@nixpkgs.nixlore.dev>
References: <277421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277421#issuecomment-1871509842
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current state of this PR: neolink is starting correctly and conencts to the camera without a problem. But as soon as I connect to neolink to get the RTSP stream, I get the following error. Maybe someone with more knowledge about this than me has an idea what's going on here:
```
GStreamer-RTSP-Server-CRITICAL **: 21:21:08.286: could not parse launch syntax (videotestsrc pattern="snow" ! video/x-raw,width=896,height=512,framerate=25/1 ! textoverlay name="inittextoverlay" text="Stream not Ready" valignment=top halignment=left font-desc="Sans, 32" ! jpegenc ! rtpjpegpay name=pay0): no element "videotestsrc"

(neolink:2442821): GLib-GObject-CRITICAL **: 21:21:08.286: g_object_force_floating: assertion 'G_IS_OBJECT (object)' failed

(neolink:2442821): GStreamer-RTSP-Server-CRITICAL **: 21:21:08.286: could not create element

```
