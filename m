From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: run0 doesn't set envvars from PAM (like doas)
Date: Wed, 16 Oct 2024 16:05:09 +0000
Message-ID: <347697.c2417275094@nixpkgs.nixlore.dev>
In-Reply-To: <347697@nixpkgs.nixlore.dev>
References: <347697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347697#issuecomment-2417275094
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that `run0` doesn't load envvars from PAM, just like doas. I'll address that in the original issue
