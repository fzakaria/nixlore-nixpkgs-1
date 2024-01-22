From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: link $lib/lib -> $lib/$targetConfig correctly and consistently
Date: Mon, 22 Jan 2024 22:59:43 +0000
Message-ID: <282236.r1837547585@nixpkgs.nixlore.dev>
In-Reply-To: <282236@nixpkgs.nixlore.dev>
References: <282236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282236#pullrequestreview-1837547585
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Cross `lib` dir seems wrong indeed, can confirm.
