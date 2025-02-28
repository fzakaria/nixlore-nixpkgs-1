From: "ccalhoun1999" <ccalhoun1999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moondeck-buddy: init at 1.6.3
Date: Fri, 28 Feb 2025 04:05:50 +0000
Message-ID: <375287.c2689666985@nixpkgs.nixlore.dev>
In-Reply-To: <375287@nixpkgs.nixlore.dev>
References: <375287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375287#issuecomment-2689666985
X-GitHub-Login: ccalhoun1999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Has anyone been able to actually use this? It just says the host is unreachable whenever I try to connect. I've opened up the port that pops up in the log when running moondeckbuddy.~
The port that pops up in log is the wrong one. You can use one opened when you install sunshine. The port for me was 47989, but I did need to add it manually.
