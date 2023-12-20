From: "Brisingr05" <Brisingr05@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spaceFM error on start
Date: Wed, 20 Dec 2023 03:01:41 +0000
Message-ID: <275426.c1863776586@nixpkgs.nixlore.dev>
In-Reply-To: <275426@nixpkgs.nixlore.dev>
References: <275426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275426#issuecomment-1863776586
X-GitHub-Login: Brisingr05
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm assuming you're using Wayland. Running `env GDK_BACKEND=x11 spacefm` should work.

Edit: Changed `spaceFM` to `spacefm`.
