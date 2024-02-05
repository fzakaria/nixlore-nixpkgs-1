From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-rs: 0.11.0+fixup -> 0.11.3
Date: Mon, 05 Feb 2024 02:09:54 +0000
Message-ID: <266959.c1926099340@nixpkgs.nixlore.dev>
In-Reply-To: <266959@nixpkgs.nixlore.dev>
References: <266959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266959#issuecomment-1926099340
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @lilyinstarlight, it looks like gst-plugins-rs has moved to a new versioning scheme.
>
> Any chance you can update this to gstreamer-1.23.1 tag? (If that is correct? I think that's what they've done...)

It is not a new versioning scheme and has always been done like this. Those `gstreamer-` tags just mark commits associated with a given gstreamer suite release, and is based on an older branch without much of a compelling reason for us to use

From <https://gitlab.freedesktop.org/gstreamer/gst-plugins-rs/-/issues/470#note_2202772>:

> I would recommend always using the latest stable release, i.e. 0.11.2 at this point.

So upstream recommends using the newer versions, I guess (and we have the update script args matching upstream's recommendation)

> I guess we're not on gstreamer-1.23 yet?

Odd gstreamer releases like 1.23 are alpha-quality and not intended to be packaged and we would wait for 1.24

From <https://gstreamer.freedesktop.org/documentation/frequently-asked-questions/getting.html?gi-language=c#what-is-the-difference-between-versions-010-and-10>

> Odd-numbered versions such as 0.9.x, 0.11.x, 1.3.x, 1.5.x, 1.7.x etc. are unstable developer releases that should generally not be used.

Thank you for checking the tags though and asking :)
