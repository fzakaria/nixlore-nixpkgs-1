From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift (now zig)
Date: Thu, 07 Nov 2024 03:28:14 +0000
Message-ID: <353261.c2461244623@nixpkgs.nixlore.dev>
In-Reply-To: <353261@nixpkgs.nixlore.dev>
References: <353261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353261#issuecomment-2461244623
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zig is fixed by https://github.com/NixOS/nixpkgs/pull/353383, which should land in the next `staging` cycle (next few weeks).

I’m not sure about that error, @mirkolenz; I wonder if it might be a deployment target version thing or some wrapper issue. Could you open a new issue for it?
