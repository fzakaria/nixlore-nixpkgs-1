From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KMail on Plasma6 on wayland: "Plugin library 'ktexttemplate_defaulttags' not found."
Date: Tue, 18 Jun 2024 10:35:37 +0000
Message-ID: <320498.c2175776305@nixpkgs.nixlore.dev>
In-Reply-To: <320498@nixpkgs.nixlore.dev>
References: <320498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320498#issuecomment-2175776305
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing `kdePackages.ktexttemplate` solves this, but IMO this should be automatically added when installing an application using it (`kmail` in my case), right?

@NixOS/qt-kde @ttuegel @vandenoever @nyanloutre
