From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networking/wireless: Restart service on wpa_supplicant.conf changes
Date: Thu, 19 Sep 2024 13:30:52 +0000
Message-ID: <343019.c2360996809@nixpkgs.nixlore.dev>
In-Reply-To: <343019@nixpkgs.nixlore.dev>
References: <343019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343019#issuecomment-2360996809
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per my [comment](https://github.com/NixOS/nixpkgs/pull/180872#issuecomment-2359581334), this change was a mistake (I didn't really think it through), so it would be better to just revert 89eb93dc3ffda68535d6ee51a7825f1de31ae658 for the time being.
