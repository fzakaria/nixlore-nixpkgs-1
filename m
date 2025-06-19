From: "Zentheon" <Zentheon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UKMM: failed to create directory (permission denied)
Date: Thu, 19 Jun 2025 01:00:30 +0000
Message-ID: <418002.c2986177506@nixpkgs.nixlore.dev>
In-Reply-To: <418002@nixpkgs.nixlore.dev>
References: <418002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418002#issuecomment-2986177506
X-GitHub-Login: Zentheon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized it's attempting to create a directory under `/home/zetheon` and not `/home/zentheon`. No idea why that is, but I'll probably close this if I figure it out...
