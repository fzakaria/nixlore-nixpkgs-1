From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: build webapp from source
Date: Sun, 05 Jan 2025 01:55:08 +0000
Message-ID: <370450.c2571467731@nixpkgs.nixlore.dev>
In-Reply-To: <370450@nixpkgs.nixlore.dev>
References: <370450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370450#issuecomment-2571467731
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe squash the two changes so we don't create and immediately delete a huge lockfile? Also let's check whether the executable bits still need to be changed on the webapp (doubt it) and I'm totally good with this PR. Well done!
