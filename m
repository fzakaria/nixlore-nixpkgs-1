From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS zedlets are run without required binaries
Date: Tue, 24 Dec 2024 18:24:36 +0000
Message-ID: <367716.c2561336009@nixpkgs.nixlore.dev>
In-Reply-To: <367716@nixpkgs.nixlore.dev>
References: <367716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367716#issuecomment-2561336009
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, looks like supplying PATH to zed.rc should've been sufficient.

Something must've borked on my end as rebuilding the configuration fixed the issue. Sorry for the noise!
