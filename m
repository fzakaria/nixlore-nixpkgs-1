From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] runInLinuxVM: refactor structuredAttrs support, fix disko
Date: Sat, 30 Nov 2024 13:02:53 +0000
Message-ID: <360413.c2508955642@nixpkgs.nixlore.dev>
In-Reply-To: <360413@nixpkgs.nixlore.dev>
References: <360413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360413#issuecomment-2508955642
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure this also fixes #359782 because of

>  I'm reverting back to /tmp/xchg here and instead am copying the attrs files into that folder as well.

Sorry, doing it the other way round was a bad decision.
