From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srcOnly: Fix bug introduced by rewrite
Date: Tue, 08 Oct 2024 18:13:20 +0000
Message-ID: <347316.c2400518238@nixpkgs.nixlore.dev>
In-Reply-To: <347316@nixpkgs.nixlore.dev>
References: <347316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347316#issuecomment-2400518238
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While the diff is small, this may not be as trivial as it seems.

It re-introduces something that was accidentally removed in a recent commit (https://github.com/NixOS/nixpkgs/pull/345198/commits/0b77f4ad4f3e5b3ed90cd95fc62d88c95910b414, which was intended to be a formatting-only change, and accidentally dropped `outputs = [ "out" ]`). It really is as trivial as it seems.
