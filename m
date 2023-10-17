From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php: `buildComposerProject` using wrong PHP package?
Date: Tue, 17 Oct 2023 09:11:24 +0000
Message-ID: <261500.c1766001101@nixpkgs.nixlore.dev>
In-Reply-To: <261500@nixpkgs.nixlore.dev>
References: <261500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261500#issuecomment-1766001101
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that with the following change, `buildPhase` will use the correct PHP: https://github.com/lorenzleutgeb/nixpkgs/commit/8e61fc4764892c2bb0965117771810ecdd614cf1
