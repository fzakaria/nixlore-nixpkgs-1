From: "geraldog" <geraldog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add aiosonic and onecache dependency
Date: Sat, 10 Aug 2024 16:09:58 +0000
Message-ID: <332808.c2282196966@nixpkgs.nixlore.dev>
In-Reply-To: <332808@nixpkgs.nixlore.dev>
References: <332808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332808#issuecomment-2282196966
X-GitHub-Login: geraldog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @gador and thank you for your extensive and caring review!

I disagree on disabling tests that require network however. They only require local networking and disabling them is pretty much equal to no tests at all.
