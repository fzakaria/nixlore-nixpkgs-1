From: "RSWilli" <RSWilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst_all_1.gstreamer: gir files don't include all methods
Date: Thu, 26 Jun 2025 08:00:59 +0000
Message-ID: <419872.c3007566824@nixpkgs.nixlore.dev>
In-Reply-To: <419872@nixpkgs.nixlore.dev>
References: <419872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419872#issuecomment-3007566824
X-GitHub-Login: RSWilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should not bindings use `gst_mini_object_ref` instead?

@jtojnar Yes you are correct, but I don't know what else might be missing. This is just something I discovered. I don't understand where these definitions get lost. There might be more missing than just `gst_buffer_ref`.

I used git diff to compare the derivation output Gst-1.0-gir with [upstream](https://gitlab.freedesktop.org/gstreamer/gstreamer/-/blob/main/girs/Gst-1.0.gir?ref_type=heads), but the formatting seems to be different so I can't tell what exactly is missing.
