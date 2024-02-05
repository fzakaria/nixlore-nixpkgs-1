From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] telegram-desktop: 4.14.9 -> 4.14.12
Date: Mon, 05 Feb 2024 15:34:00 +0000
Message-ID: <285603.c1927270745@nixpkgs.nixlore.dev>
In-Reply-To: <285603@nixpkgs.nixlore.dev>
References: <285603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285603#issuecomment-1927270745
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see the build log but if deprecated API is really the cause then the right way would be to set the right deployment target I guess. Upstream supports macOS versions starting with 10.13.
