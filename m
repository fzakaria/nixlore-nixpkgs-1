From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Tue, 27 Aug 2024 12:55:07 +0000
Message-ID: <332350.c2312486827@nixpkgs.nixlore.dev>
In-Reply-To: <332350@nixpkgs.nixlore.dev>
References: <332350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332350#issuecomment-2312486827
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@metalflow considering your logs indicates you were building RPMs, I think you might be commenting on the wrong repository/issue.

Regardless it is likely that your distribution has patched 470xx to support 6.10 which we can look at including in our builds.
