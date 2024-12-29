From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox on darwin pulls in pipewire, causes eval error
Date: Sun, 29 Dec 2024 14:12:18 +0000
Message-ID: <366581.c2564737818@nixpkgs.nixlore.dev>
In-Reply-To: <366581@nixpkgs.nixlore.dev>
References: <366581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366581#issuecomment-2564737818
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`firefox` the package (the wrapped version) is not - yet? - supported for Darwin. Please use `firefox-unwrapped`.
