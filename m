From: "gnull" <gnull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: immich on aarch64-linux
Date: Fri, 11 Oct 2024 14:24:03 +0000
Message-ID: <347911.c2407527208@nixpkgs.nixlore.dev>
In-Reply-To: <347911@nixpkgs.nixlore.dev>
References: <347911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347911#issuecomment-2407527208
X-GitHub-Login: gnull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@diogotcorreia v0.2.1 is the version that's currently in NixOS stable. Looks like my config uses immich from unstable, but it's postgresql pacakge gets taken from stable. I'll try to fix my config and test it again.

@RossComputerGuy [this](https://pine64.org/devices/rock64/) is the board I'm running.
