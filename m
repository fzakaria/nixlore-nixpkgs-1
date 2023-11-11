From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: 20231030 -> 20231111
Date: Sat, 11 Nov 2023 19:32:01 +0000
Message-ID: <266869.c1806899077@nixpkgs.nixlore.dev>
In-Reply-To: <266869@nixpkgs.nixlore.dev>
References: <266869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266869#issuecomment-1806899077
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a total of 20MB compressed, and we only copy the firmware that is required by the drivers you include in the initrd. I don't think it's a big deal.
