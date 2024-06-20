From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gst-plugins-good: restore support for dlopen libsoup on Darwin
Date: Thu, 20 Jun 2024 21:44:49 +0000
Message-ID: <317737.r2131432843@nixpkgs.nixlore.dev>
In-Reply-To: <317737@nixpkgs.nixlore.dev>
References: <317737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317737#pullrequestreview-2131432843
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Finally getting a chance to look at this, I'm broadly okay with the change and it does appear like it should work around (at least for nixpkgs) the issue outlined at <https://gitlab.freedesktop.org/gstreamer/gstreamer/-/issues/1171#note_2290789>

I will echo @jtojnar that the gst-plugins-good patch should probably be split into one for the functionality (that could at least be submitted upstream for review) and another for the substitution to embed an absolute fallback path. But I'm not going to personally block this PR on that

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>
