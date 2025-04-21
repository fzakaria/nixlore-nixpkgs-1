From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.lomiri-thumbnailer: Work around gst-plugins-bad weirdness
Date: Mon, 21 Apr 2025 20:28:18 +0000
Message-ID: <400022.c2819439898@nixpkgs.nixlore.dev>
In-Reply-To: <400022@nixpkgs.nixlore.dev>
References: <400022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400022#issuecomment-2819439898
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg aarch64-linux checks are, as usual, failing due to abysmally slow performance during VM tests... *siiigh*

x86_64-linux ones pass though, so I'm assuming this *should* work fine.

Merging to get all the other Lomiri stuff building again.
