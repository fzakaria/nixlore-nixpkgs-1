From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: speechd: socket activation breaks speechd integration on several packages
Date: Wed, 21 May 2025 22:30:04 +0000
Message-ID: <409485.c2899410598@nixpkgs.nixlore.dev>
In-Reply-To: <409485@nixpkgs.nixlore.dev>
References: <409485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409485#issuecomment-2899410598
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird. Looking at qspeech, it should just use the speechd library:

https://github.com/qt/qtspeech/blob/ec30475d4721d965bb72d9f04a838ae7b235d7f6/src/plugins/tts/speechdispatcher/qtexttospeech_speechd.cpp#L58
