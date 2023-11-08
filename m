From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.amazon-ion: 0.10.0 -> 0.11.1; fix build
Date: Wed, 08 Nov 2023 12:36:33 +0000
Message-ID: <266252.c1801805653@nixpkgs.nixlore.dev>
In-Reply-To: <266252@nixpkgs.nixlore.dev>
References: <266252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266252#issuecomment-1801805653
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updating breaks build for other (somewhat old) modules. leaving at 0.10.0 breaks at nameerror unable to find ionc. abandoning change.
