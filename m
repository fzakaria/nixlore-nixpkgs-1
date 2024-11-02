From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portaudio: apple-sdk migration
Date: Sat, 02 Nov 2024 10:29:04 +0000
Message-ID: <353078.c2452947247@nixpkgs.nixlore.dev>
In-Reply-To: <353078@nixpkgs.nixlore.dev>
References: <353078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353078#issuecomment-2452947247
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy Should I use `apple-sdk` or `apple-sdk_11` here (because of #352129)?

My thinking here was to use 11.0 directly, so when `apple-sdk_11` becomes `apple-sdk` it won't trigger a rebuild.
Is my assumption correct?
