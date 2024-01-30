From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee not working
Date: Tue, 30 Jan 2024 20:23:18 +0000
Message-ID: <267540.c1917829285@nixpkgs.nixlore.dev>
In-Reply-To: <267540@nixpkgs.nixlore.dev>
References: <267540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267540#issuecomment-1917829285
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anonimo0-0

I suspect you might be running into https://github.com/NixOS/nixpkgs/pull/277694

However it looks like that recently got backported into `23.11`, so can anyone confirm this issue remains after updating to the latest release of `nixos-23.11`?
