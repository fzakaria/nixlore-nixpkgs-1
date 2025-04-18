From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devpod-desktop: refactor; devpod{,-desktop}: 0.5.20 -> 0.6.15
Date: Fri, 18 Apr 2025 22:30:51 +0000
Message-ID: <341884.c2816290999@nixpkgs.nixlore.dev>
In-Reply-To: <341884@nixpkgs.nixlore.dev>
References: <341884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341884#issuecomment-2816290999
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Devpod 0.5.x is stuck on Tauri v1.
The automatic updates to 0.6.x are obviously failing, as webkltgtk and other dependencies break with the update, see https://github.com/NixOS/nixpkgs/pull/346139

I went and did the update to 0.6.15 myself, mostly hoping to drop yet another `libsoup_2_4` dependency:
https://github.com/LordGrimmauld/nixpkgs/commit/d20f03be3875736e456166b79bb04b3c3e13f11d

Feel free to cherry-pick that into this PR. If not thats fine too, then i'll open this as a follow-up.
