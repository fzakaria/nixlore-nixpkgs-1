From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: thunderbird: Calendar does not work
Date: Fri, 16 May 2025 06:02:07 +0000
Message-ID: <407300.c2885721499@nixpkgs.nixlore.dev>
In-Reply-To: <407300@nixpkgs.nixlore.dev>
References: <407300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407300#issuecomment-2885721499
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the reason is that thunderbird needs a patched ICU (see e.g. `git grep "icu73'"`) and addition of new version broke this silently.
