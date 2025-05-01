From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: switch fails in bastion-host scenario
Date: Thu, 01 May 2025 15:24:01 +0000
Message-ID: <403282.c2845060892@nixpkgs.nixlore.dev>
In-Reply-To: <403282@nixpkgs.nixlore.dev>
References: <403282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403282#issuecomment-2845060892
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you think about supporting both?

I think we can just partially restore this code: https://github.com/NixOS/nixpkgs/pull/364698/files#diff-9eab35de8f3c30f0642e4161f02e7362347759ee917c49d07913fd36702e50bfL147-L165. This basically does what we want.
