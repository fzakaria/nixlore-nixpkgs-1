From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.11] jellyfin, jellyfin-web: 10.9.1 -> 10.9.3, 10.9.2 -> 10.9.3
Date: Sun, 02 Jun 2024 16:09:15 +0000
Message-ID: <315288.c2143916784@nixpkgs.nixlore.dev>
In-Reply-To: <315288@nixpkgs.nixlore.dev>
References: <315288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315288#issuecomment-2143916784
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something seems to be going wrong with the regex source generator. According to the log message, the regex is invalid. I don’t know why it would be failing on Darwin when it’s being accepted on Linux. The code isn’t platform-specific.
