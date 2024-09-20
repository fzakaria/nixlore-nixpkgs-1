From: "ahuston-0" <ahuston-0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant secretsFile changes wrt special characters
Date: Fri, 20 Sep 2024 18:10:04 +0000
Message-ID: <342140.c2364267996@nixpkgs.nixlore.dev>
In-Reply-To: <342140@nixpkgs.nixlore.dev>
References: <342140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342140#issuecomment-2364267996
X-GitHub-Login: ahuston-0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alright fixed, it was user error on my part (switched to `psk` instead of `pskRaw` when i was initially debugging and didnt switch back before applying the patch). Issue is solved for me
