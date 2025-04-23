From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LibreOffice: Doesn't detect JRE runtime when trying to run Base or install extensions
Date: Wed, 23 Apr 2025 10:52:49 +0000
Message-ID: <344494.c2823889951@nixpkgs.nixlore.dev>
In-Reply-To: <344494@nixpkgs.nixlore.dev>
References: <344494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344494#issuecomment-2823889951
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Presence of Java in `PATH` seems to make LibreOffice internally record the location of the `java` binary in the settings.

Can we patch/wrap LibreOffice to always use a JRE we bundle with it?
