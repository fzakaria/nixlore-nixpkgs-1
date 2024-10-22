From: "DarkKronicle" <DarkKronicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6ct not detecting installed qt styles
Date: Tue, 22 Oct 2024 18:50:24 +0000
Message-ID: <350514.c2430007092@nixpkgs.nixlore.dev>
In-Reply-To: <350514@nixpkgs.nixlore.dev>
References: <350514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350514#issuecomment-2430007092
X-GitHub-Login: DarkKronicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looked into this, and found what I think is the issue:

https://bugreports.qt.io/browse/QTBUG-130109

They're supposedly having a meeting today to see when 6.8.1 will be released. Tentatively mid November

https://www.mail-archive.com/releasing@qt-project.org/msg02629.html
