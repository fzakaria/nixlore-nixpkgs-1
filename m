From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-23.11] bluez: cherry-pick upstream fix for devices not pairing sometimes
Date: Sat, 20 Jan 2024 11:05:53 +0000
Message-ID: <281154.c1902066535@nixpkgs.nixlore.dev>
In-Reply-To: <281154@nixpkgs.nixlore.dev>
References: <281154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281154#issuecomment-1902066535
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An extra/explicit `@ofborg eval` comment fixed it.
