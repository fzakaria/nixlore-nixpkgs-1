From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: run0 doesn't set envvars from PAM (like doas)
Date: Wed, 16 Oct 2024 11:55:58 +0000
Message-ID: <347697.c2416600586@nixpkgs.nixlore.dev>
In-Reply-To: <347697@nixpkgs.nixlore.dev>
References: <347697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347697#issuecomment-2416600586
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure it matters, but at least `LOCALE_ARCHIVE_2_27` is not set in there (`LOCALE_ARCHIVE` seems to be though).
