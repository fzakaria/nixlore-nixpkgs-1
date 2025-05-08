From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.firebase-messaging: unbreak
Date: Thu, 08 May 2025 10:54:21 +0000
Message-ID: <405025.c2862619325@nixpkgs.nixlore.dev>
In-Reply-To: <405025@nixpkgs.nixlore.dev>
References: <405025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405025#issuecomment-2862619325
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ideally we wouldn't propagate protobuf5, and the fact that nitrokey already does it (https://github.com/NixOS/nixpkgs/pull/346706) strikes me as an oversight. Not sure if we should look for an other solution or just be a bit more pragmatic here. It does seem however that firebase-messaging will propagate the protobuf5 package into home-assistant via ring-doorbell
