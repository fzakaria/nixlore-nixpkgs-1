From: "RichardJActon" <RichardJActon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rstudio: fails to launch
Date: Sun, 24 May 2026 21:52:09 +0000
Message-ID: <422962.c4530061828@nixpkgs.nixlore.dev>
In-Reply-To: <422962@nixpkgs.nixlore.dev>
References: <422962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422962#issuecomment-4530061828
X-GitHub-Login: RichardJActon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TomaSajt discovered a while ago (discussed in the nixpkgs R matrix channel) that bizarrely certain fonts seem to cause rstudio to segfault when launched, presumably an upstream issue. I think noto-fonts was the culprit on my system. The previous gpu related log info seems unrelated.
