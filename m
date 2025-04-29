From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mocket: disable test_httprettish_httpx_session on darwin
Date: Tue, 29 Apr 2025 13:53:01 +0000
Message-ID: <400644.r2803677694@nixpkgs.nixlore.dev>
In-Reply-To: <400644@nixpkgs.nixlore.dev>
References: <400644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400644#pullrequestreview-2803677694
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The revert will have to go through staging due to large number of linux rebuilds. This is a good stop-gap until we figure it out to unblock important packages for darwin like ansible.

Reviewed-by: booxter <booxter@users.noreply.github.com>
