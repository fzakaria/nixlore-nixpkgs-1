From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cacert: 3.111 -> 3.112
Date: Wed, 28 May 2025 19:37:18 +0000
Message-ID: <411806.c2917410684@nixpkgs.nixlore.dev>
In-Reply-To: <411806@nixpkgs.nixlore.dev>
References: <411806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411806#issuecomment-2917410684
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then that was a mistake. But we separate nss and cacert so we don't have to bump cacert all the time, because only few nss changes contain actual cacert changes.
