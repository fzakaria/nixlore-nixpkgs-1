From: "wlcx" <wlcx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frescobaldi: 3.3.0 -> 4.0.0
Date: Tue, 08 Apr 2025 11:27:54 +0000
Message-ID: <395139.c2786123641@nixpkgs.nixlore.dev>
In-Reply-To: <395139@nixpkgs.nixlore.dev>
References: <395139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395139#issuecomment-2786123641
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

^ ditto - I also notice that the 2.0.0 changelog says they migrated to qt6 -  which might be some of the problem.

I tried just changing to pyqt6 last night and there were still import errors for `PyQT6.qtpdf`, but after a cursory look around I can't see anything obvious about what might provide that. Will have a poke about.
