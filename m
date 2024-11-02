From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portaudio: apple-sdk migration
Date: Sat, 02 Nov 2024 22:58:12 +0000
Message-ID: <353078.c2453218399@nixpkgs.nixlore.dev>
In-Reply-To: <353078@nixpkgs.nixlore.dev>
References: <353078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353078#issuecomment-2453218399
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm maybe the musescore change can be decoupled from the portaudio change? Although they are related? It's just that changes to musescore alone don't need to go through `staging`, and not only that, I'm updating musescore in #353207 , so there's a small chance of merge conflicts.
