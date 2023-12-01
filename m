From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchtorrent, fetchipfs: default to unfree
Date: Fri, 01 Dec 2023 02:39:08 +0000
Message-ID: <271210.c1835362092@nixpkgs.nixlore.dev>
In-Reply-To: <271210@nixpkgs.nixlore.dev>
References: <271210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271210#issuecomment-1835362092
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree with this. Bittorrent is a protocol for sending files in a content addressed manner over the internet, it has no relationship to licenses, free or unfree. If you're going to do this, then please also mark other fetchers like IPFS as unfree too. Read some of the discussions that took place in https://github.com/NixOS/nixpkgs/pull/212930#issuecomment-1436013726.
