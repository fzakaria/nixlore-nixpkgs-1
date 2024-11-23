From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various: fixes for strictDeps = true
Date: Sat, 23 Nov 2024 09:46:22 +0000
Message-ID: <355844.c2495420049@nixpkgs.nixlore.dev>
In-Reply-To: <355844@nixpkgs.nixlore.dev>
References: <355844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355844#issuecomment-2495420049
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why not also add `strictDeps = true;` ?

I have seen some silent breakage in e.g. pulseaudio when setting that, so I was a bit hesistant to just add it. But I suppose we'll see if it breaks anything for these packages.
