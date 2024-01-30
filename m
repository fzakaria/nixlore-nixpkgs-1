From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt: Newly introduced QML import mechanism breaks KDE application
Date: Tue, 30 Jan 2024 07:11:06 +0000
Message-ID: <284912.c1916206521@nixpkgs.nixlore.dev>
In-Reply-To: <284912@nixpkgs.nixlore.dev>
References: <284912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284912#issuecomment-1916206521
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you post the values of `QML2_IMPORT_PATH` and `NIXPKGS_QT5_QML_IMPORT_PATH` in the environment you're running it from? Also, does this still happen if running with those variables unset?
