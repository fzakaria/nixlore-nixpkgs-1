From: "sburris0" <sburris0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway display scaling is broken when using flakes
Date: Sun, 08 Sep 2024 19:24:57 +0000
Message-ID: <339933.c2336796598@nixpkgs.nixlore.dev>
In-Reply-To: <339933@nixpkgs.nixlore.dev>
References: <339933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339933#issuecomment-2336796598
X-GitHub-Login: sburris0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah turns out a new non-flake build has the same problem. Some update caused an issue. Going to close this, may open a new issue later.

Update: seems to be caused by some i915 video driver issue caused by updating the kernel from 6.6 -> 6.10, not sure which version yet.
