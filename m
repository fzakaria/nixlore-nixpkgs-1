From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-23.11] bluez: cherry-pick upstream fix for devices not pairing sometimes
Date: Tue, 16 Jan 2024 14:57:38 +0000
Message-ID: <281154.c1893917240@nixpkgs.nixlore.dev>
In-Reply-To: <281154@nixpkgs.nixlore.dev>
References: <281154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281154#issuecomment-1893917240
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased to trigger new ofborg eval (I don't trust the negative result).

I rebuilt my NixOS 23.11 system with this patch and it got my PS5 DualSense controller pairing again :tada:
