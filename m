From: "ZeroEcks" <ZeroEcks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: switch to openexr_3
Date: Mon, 10 Mar 2025 13:38:00 +0000
Message-ID: <375774.c2710627478@nixpkgs.nixlore.dev>
In-Reply-To: <375774@nixpkgs.nixlore.dev>
References: <375774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375774#issuecomment-2710627478
X-GitHub-Login: ZeroEcks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right, I confused `WITH_PROTOBUF` for `BUILD_PROTOBUF`. It should be `ON` by default so no harm turning it on if you saw weirdness.
