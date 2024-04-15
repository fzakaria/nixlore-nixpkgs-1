From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libproxy: 0.4.18 -> 0.5.3
Date: Mon, 15 Apr 2024 10:30:19 +0000
Message-ID: <272353.c2056491163@nixpkgs.nixlore.dev>
In-Reply-To: <272353@nixpkgs.nixlore.dev>
References: <272353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272353#issuecomment-2056491163
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is another issue caused by us interpreting `Requires.private` differently. We should probably revert https://github.com/libproxy/libproxy/pull/239
