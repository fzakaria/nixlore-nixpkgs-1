From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixosTests.influxdb2
Date: Wed, 25 Sep 2024 12:10:50 +0000
Message-ID: <344229.c2373908315@nixpkgs.nixlore.dev>
In-Reply-To: <344229@nixpkgs.nixlore.dev>
References: <344229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344229#issuecomment-2373908315
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm this seems completely unrelated to our preStart script, as this error occurs way before that even runs. I'm not sure what is happening here exactly, but I'll try to figure it out separately. It doesn't make sense IMO to block this change on that.
