From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] hostapd: apply patch for CVE-2024-3596
Date: Sun, 14 Jul 2024 18:24:57 +0000
Message-ID: <327155.c2227443394@nixpkgs.nixlore.dev>
In-Reply-To: <327155@nixpkgs.nixlore.dev>
References: <327155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327155#issuecomment-2227443394
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I completely forgot the backport issue, thanks for reapplying it!

Build succeeds and `wpa_supplicant` tests (which also tests hostapd somewhat) run successfully.
