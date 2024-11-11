From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add missing variant requirements for amf
Date: Mon, 11 Nov 2024 20:29:38 +0000
Message-ID: <353118.c2468970842@nixpkgs.nixlore.dev>
In-Reply-To: <353118@nixpkgs.nixlore.dev>
References: <353118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353118#issuecomment-2468970842
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switched it over to just make it explicitly set when headless is selected, this should cause no rebuild.
