From: "quantum9Innovation" <quantum9Innovation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sleep (s2idle) no longer working
Date: Tue, 31 Dec 2024 10:57:59 +0000
Message-ID: <369584.c2566346463@nixpkgs.nixlore.dev>
In-Reply-To: <369584@nixpkgs.nixlore.dev>
References: <369584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369584#issuecomment-2566346463
X-GitHub-Login: quantum9Innovation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've determined that the issue is with an aquamarine package update (see https://github.com/hyprwm/aquamarine/compare/v0.5.0..v0.5.1 for the diff) introduced in #367355 (offending commit is 9d99eae33a848a224c879ed99bcc3cc3e0ccc2a5). I'm closing this issue and will file it in the aquamarine repository instead.
