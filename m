From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slint-viewer: init at 1.10.0
Date: Mon, 28 Apr 2025 09:19:10 +0000
Message-ID: <394944.c2834568915@nixpkgs.nixlore.dev>
In-Reply-To: <394944@nixpkgs.nixlore.dev>
References: <394944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394944#issuecomment-2834568915
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This absolutely should not have been merged as is.

1) The binary does not even start when built without Qt
2) The optional flag is completely unnecessary
3) Libraries should never go to nativeBuildInputs
