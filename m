From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: live555
Date: Fri, 01 Mar 2024 21:47:37 +0000
Message-ID: <280885.c1973970986@nixpkgs.nixlore.dev>
In-Reply-To: <280885@nixpkgs.nixlore.dev>
References: <280885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280885#issuecomment-1973970986
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't look like you applied the overlay; the name is still `02.23` in the log when it should be `02.28`.
