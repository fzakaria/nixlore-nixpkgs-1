From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make nix.settings.system-features default mergeable again
Date: Tue, 04 Mar 2025 15:35:59 +0000
Message-ID: <383052.c2698049397@nixpkgs.nixlore.dev>
In-Reply-To: <383052@nixpkgs.nixlore.dev>
References: <383052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383052#issuecomment-2698049397
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All this seems to be a workaround because of limitations with lists. There should probably be an attrset of features, with enable/disable flags for each.

Feels like this should be a different pull request. It would also need to handle lists as well for backwards compatibility.
