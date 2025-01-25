From: "Saladin1812" <Saladin1812@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ols: Illegal hardware instruction (core dumped)
Date: Sat, 25 Jan 2025 09:57:51 +0000
Message-ID: <374371.c2613883016@nixpkgs.nixlore.dev>
In-Reply-To: <374371@nixpkgs.nixlore.dev>
References: <374371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374371#issuecomment-2613883016
X-GitHub-Login: Saladin1812
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using `-microarch:native` in the pkg does cause illegal instructions so it should be fine.. but ya it requires testing of course.
