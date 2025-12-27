From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svox: 2018-02-14 -> 2021-05-06 + darwin fix
Date: Sat, 27 Dec 2025 17:33:51 +0000
Message-ID: <375450.c3694114441@nixpkgs.nixlore.dev>
In-Reply-To: <375450@nixpkgs.nixlore.dev>
References: <375450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375450#issuecomment-3694114441
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [Upstream diff](https://github.com/ihuguet/picotts/compare/e3ba46009ee868911fa0b53db672a55f9cc13b1c...21089d223e177ba3cb7e385db8613a093dff74b5) looks okay.
> 
> 
> 
> Any reason to rebase this on staging? It does not look like there are many rebuilds.

Oh, strange. I just wanted to rebase this somewhat dated PR to the current master, since there was a minor merge conflict and I wanted to try again to get this finally merged... Then I realized it had the 501+ rebuilds label and thus went for staging instead. But that is seemingly no longer necessary, the label got removed after the rebase. Will revert again to (current) master later. Sorry for the noise 😅.
