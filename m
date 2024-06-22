From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: add webrtc support on wayland
Date: Sat, 22 Jun 2024 10:48:58 +0000
Message-ID: <321710.r2133696261@nixpkgs.nixlore.dev>
In-Reply-To: <321710@nixpkgs.nixlore.dev>
References: <321710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321710#pullrequestreview-2133696261
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

i'm a bit confused here. what exactly does this flag solve? from my testing, both audio and video sharing work perfectly fine without this - as intended through venmic. is this not the case for you?

in any case, the commit message should also be changed. this does not "add webrtc support". webrtc is already enabled by default for this build of electron, and this flag doesn't enable it
