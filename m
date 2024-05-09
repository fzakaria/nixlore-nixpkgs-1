From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ddcci-driver
Date: Thu, 09 May 2024 13:07:57 +0000
Message-ID: <297312.c2102626935@nixpkgs.nixlore.dev>
In-Reply-To: <297312@nixpkgs.nixlore.dev>
References: <297312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297312#issuecomment-2102626935
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you are right. It doesn't fix the underlying problem. The manual workaround is needed for now. The patch got merged upstream, but I don't know when we'll have a real fix. The maintainer's last message 6 days ago: https://gitlab.com/ddcci-driver-linux/ddcci-driver-linux/-/merge_requests/15#note_1890655664
