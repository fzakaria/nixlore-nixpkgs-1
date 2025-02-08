From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lomiri.lomiri-thumbnailer: Raise default extraction timeout
Date: Sat, 08 Feb 2025 12:08:11 +0000
Message-ID: <380214.c2645268354@nixpkgs.nixlore.dev>
In-Reply-To: <380214@nixpkgs.nixlore.dev>
References: <380214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380214#issuecomment-2645268354
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passes consistently on my aarch64-linux hardware (5/5 times). I'll also add `nixosTests.lomiri-gallery-app` as a `passthru.tests` entry for `lomiri.lomiri-thumbnailer`, since it involves running the thumbnailer on a variety of formats (though the only really interesting one is the MP4 video I guess).
