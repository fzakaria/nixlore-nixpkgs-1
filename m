From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libwacom: checks are flakey
Date: Sat, 20 Jul 2024 16:13:47 +0000
Message-ID: <328140.c2241195753@nixpkgs.nixlore.dev>
In-Reply-To: <328140@nixpkgs.nixlore.dev>
References: <328140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328140#issuecomment-2241195753
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem. It's really irritating. Appears to be some sort of 30 second wall time deadline, which under load isn't reasonable.

Sadly the log for the failure has rolled. Next time it happens I'll post here.
