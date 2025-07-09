From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio: 31.0.4 -> 31.1.0
Date: Wed, 09 Jul 2025 14:47:10 +0000
Message-ID: <423434.r3001874720@nixpkgs.nixlore.dev>
In-Reply-To: <423434@nixpkgs.nixlore.dev>
References: <423434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423434#pullrequestreview-3001874720
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I somehow needed to remove and add the pipewire screen capture source to get rid of color distortions. As this is probably an upstream issue, it's not our bug and blocking us here.

Another thing I've discovered is that browser sources don't display anything. Also with a clean config. After more testing, I discovered that this issue is also to be present for me with 31.0.4 (even though browser sources should've fixed in the past). This is thus also not an issue for this version bump though.

So let's merge and see if others stumble on these issues or if it's just a problem with my hardware/state.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
