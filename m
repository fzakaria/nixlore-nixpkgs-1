From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitstatus on x86_64-darwin
Date: Mon, 25 Nov 2024 09:44:55 +0000
Message-ID: <358116.c2497441428@nixpkgs.nixlore.dev>
In-Reply-To: <358116@nixpkgs.nixlore.dev>
References: <358116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358116#issuecomment-2497441428
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry, I mean that your bisected commit https://github.com/NixOS/nixpkgs/commit/a061b02a6fc13985524e3fb5bf1da25b950d42ef is a revert of my commit https://github.com/NixOS/nixpkgs/commit/c455166b5f3e62357fd0c40be2721dd78c36cfca from the same day. So if this was working before the `staging` cycle those were in, then you probably want to skip that day’s churn and look earlier. (But it’s also possible that the changes that were related to that one from around the same time might be the cause.)

It is in any event very strange to me that adding the bootstrap SDK back fixes this. I cannot fathom why.
