From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt: Newly introduced QML import mechanism breaks KDE application
Date: Tue, 30 Jan 2024 07:40:08 +0000
Message-ID: <284912.c1916242320@nixpkgs.nixlore.dev>
In-Reply-To: <284912@nixpkgs.nixlore.dev>
References: <284912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284912#issuecomment-1916242320
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you run it with `QT_LOGGING_RULES=qt.qml.import=true` and post the log?
