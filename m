From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portaudio: apple-sdk migration
Date: Mon, 04 Nov 2024 16:36:30 +0000
Message-ID: <353078.c2455181746@nixpkgs.nixlore.dev>
In-Reply-To: <353078@nixpkgs.nixlore.dev>
References: <353078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353078#issuecomment-2455181746
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't need to do anything fancy. Just use PortAudio as a normal dependency, no overrides, no propagation. The override stuff was hacking around flaws of the old pattern.
