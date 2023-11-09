From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-10-26
Date: Thu, 09 Nov 2023 17:55:11 +0000
Message-ID: <263535.c1804295773@nixpkgs.nixlore.dev>
In-Reply-To: <263535@nixpkgs.nixlore.dev>
References: <263535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263535#issuecomment-1804295773
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#266172 is waiting review from @sternenseemann. I believe the Haskell maintainers would prefer this not wait for the next cycle due to possible impact on end-users without the fix (even though applying it will cause a lot of rebuilds on Darwin).
