From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.9.12 -> 1.9.13
Date: Sun, 11 Feb 2024 18:37:08 +0000
Message-ID: <287512.c1937833513@nixpkgs.nixlore.dev>
In-Reply-To: <287512@nixpkgs.nixlore.dev>
References: <287512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287512#issuecomment-1937833513
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had it set because the Framework 13 firmware was in beta at the time. Then it just stuck there until now.

I don't personally need it now - but [others are indeed using it](https://github.com/search?q=lang%3Anix+enableTestRemote&type=code) so likely there needs to be a migration path that just doesn't cause a "this option doesn't exist" error.
