From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: add __structuredAttrs support to setup hooks
Date: Fri, 12 Jul 2024 16:38:57 +0000
Message-ID: <299622.c2225941576@nixpkgs.nixlore.dev>
In-Reply-To: <299622@nixpkgs.nixlore.dev>
References: <299622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299622#issuecomment-2225941576
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The passthru.tests should be removed.
> 

Addressed.

> Also, the updateScript should be splitted to its own commit.

This pull request doesn't touch the `updateScript`. If it is not for adding `passthru.tests`, we could keep `passthru.updateScript` intact.
