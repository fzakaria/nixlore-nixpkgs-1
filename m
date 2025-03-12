From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-run0: PAM failure after successful auth
Date: Wed, 12 Mar 2025 11:01:55 +0000
Message-ID: <361592.c2717485825@nixpkgs.nixlore.dev>
In-Reply-To: <361592@nixpkgs.nixlore.dev>
References: <361592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361592#issuecomment-2717485825
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 While setting `security.pam.services.systemd-run0 = {};` does work, it differs from what upstream is shipping. I was trying to minimize the diff so every use case is supported but unfortunately dropped the ball at some point due to the state of our pam module. I will try to open a PR in the next few days.
