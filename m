From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komac: migrate to `finalAttrs`
Date: Thu, 06 Mar 2025 03:24:15 +0000
Message-ID: <387439.r2663224170@nixpkgs.nixlore.dev>
In-Reply-To: <387439@nixpkgs.nixlore.dev>
References: <387439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387439#pullrequestreview-2663224170
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can understand the motivation for replacing `rec` with `finalAttrs`.
Is it also desirable to change from the current `let-in` style?

I don't know the details of the background. I just found https://github.com/NixOS/nixpkgs/issues/293452 and https://github.com/NixOS/nixpkgs/pull/194475. The issues seem to be under discussion.
