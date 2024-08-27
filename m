From: "rcmlz" <rcmlz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.6.1
Date: Tue, 27 Aug 2024 17:48:04 +0000
Message-ID: <326102.c2313173911@nixpkgs.nixlore.dev>
In-Reply-To: <326102@nixpkgs.nixlore.dev>
References: <326102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326102#issuecomment-2313173911
X-GitHub-Login: rcmlz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this on Gitlab: https://gitlab.com/filius1/filius/-/issues/94 - which addesses the black pattern issue.

Let's try the workaround given here: https://gitlab.com/filius1/filius/-/issues/94#note_1614047430

Someone provided me with a workaround :  launching it with -Dswing.defaultlaf=javax.swing.plaf.metal.MetalLookAndFeel -Dswing.crossplatformlaf=javax.swing.plaf.metal.MetalLookAndFeel -Dswing.aatext=true -Dawt.useSystemAAFontSettings=on makes the terminal behave correctly.
