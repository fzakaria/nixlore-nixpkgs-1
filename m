From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanata: add missing darwin dependencies
Date: Sat, 05 Oct 2024 20:00:07 +0000
Message-ID: <334243.c2395174019@nixpkgs.nixlore.dev>
In-Reply-To: <334243@nixpkgs.nixlore.dev>
References: <334243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334243#issuecomment-2395174019
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's the errors that I am seeing. The hashes match, so I'm really not sure why I am getting the errors at all. Happy to take this over to that PR or over to Matrix so we don't add unrelated comments to this PR.

Ah, thanks. Try updating your branch. I botched a change to some feedback, which resulted in accidentally added a trailing `\n` to one of the hashes, causing them not to compare equal.
