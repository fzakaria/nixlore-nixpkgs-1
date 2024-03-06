From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.qtspeech: unable to located text-to-speech plugins
Date: Wed, 06 Mar 2024 13:35:47 +0000
Message-ID: <293701.c1980890241@nixpkgs.nixlore.dev>
In-Reply-To: <293701@nixpkgs.nixlore.dev>
References: <293701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293701#issuecomment-1980890241
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the example application at https://code.qt.io/cgit/qt/qtspeech.git/tree/examples/speech/hello_speak?h=6.6 and it works fine. Make sure you wrap the final binary with `wrapQtAppsHook`.
