From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhsenv-bubblewrap: fix fhsenv etc entries
Date: Mon, 04 Mar 2024 08:53:36 +0000
Message-ID: <286360.c1976041849@nixpkgs.nixlore.dev>
In-Reply-To: <286360@nixpkgs.nixlore.dev>
References: <286360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286360#issuecomment-1976041849
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will find some time to analyze the problem a bit more some other time, and write better description.

Though, as you see, the current behavior is wrong, and the fix at least doesn't make it worse. We could either spend more time on understanding a 3rd-party software, or we push this fix out for now and notify the downstream affected packages. But in the former case, it would be good to timebox it too.
