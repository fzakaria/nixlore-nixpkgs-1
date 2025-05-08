From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.firebase-messaging: unbreak
Date: Thu, 08 May 2025 17:27:56 +0000
Message-ID: <405025.c2863775791@nixpkgs.nixlore.dev>
In-Reply-To: <405025@nixpkgs.nixlore.dev>
References: <405025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405025#issuecomment-2863775791
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pythonRelaxDeps` seems to work just fine, or at least everything builds like before.

Then for my understanding; why is it not ideal to propagate protobuf5?
