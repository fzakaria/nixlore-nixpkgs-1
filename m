From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rstudioWrapper` Breaks On MacOS in `buildenv` unless it is alone
Date: Mon, 10 Mar 2025 19:13:50 +0000
Message-ID: <388770.c2711584442@nixpkgs.nixlore.dev>
In-Reply-To: <388770@nixpkgs.nixlore.dev>
References: <388770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388770#issuecomment-2711584442
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce the issue and confirm that the fix #388779 fixes it
