From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moneydance: 2023.3_5064 -> 2024.1_5118
Date: Tue, 23 Apr 2024 21:15:34 +0000
Message-ID: <306372.r2018315058@nixpkgs.nixlore.dev>
In-Reply-To: <306372@nixpkgs.nixlore.dev>
References: <306372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306372#pullrequestreview-2018315058
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think this kind of setting should be done at the system level at your configuration instead of by application (like e.g.: theme settings), otherwise we will have lots of applications applying anti-aliasing in different ways.

I can also think that users that don't want anti-aliasing would be really annoyed if some random application is applying anti-aliasing for them.
