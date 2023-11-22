From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 8.1.3 -> 8.2.0
Date: Wed, 22 Nov 2023 13:50:56 +0000
Message-ID: <267666.c1822811192@nixpkgs.nixlore.dev>
In-Reply-To: <267666@nixpkgs.nixlore.dev>
References: <267666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267666#issuecomment-1822811192
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a followup without pasting the entire test log, all of these are timing out because they can't connect to SPICE, which if I recall correctly has always been true. LGTM!
