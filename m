From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bork: init at 7.0.0
Date: Mon, 30 Oct 2023 23:38:06 +0000
Message-ID: <264473.c1786209626@nixpkgs.nixlore.dev>
In-Reply-To: <264473@nixpkgs.nixlore.dev>
References: <264473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264473#issuecomment-1786209626
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted this to draft, as `bork` is (also) meant to be used as a library,
so I should presumably make it part of `python3Packages`.
