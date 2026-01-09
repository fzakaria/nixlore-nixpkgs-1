From: "moy" <moy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: auto-multiple-choice needs imagemagick
Date: Fri, 09 Jan 2026 12:33:55 +0000
Message-ID: <288249.c3728732075@nixpkgs.nixlore.dev>
In-Reply-To: <288249@nixpkgs.nixlore.dev>
References: <288249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288249#issuecomment-3728732075
X-GitHub-Login: moy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, while we're at it, we need some of the following perl packages to be able to send emails using AMC: EmailAddress, EmailMIME, EmailSender, EmailSimple.

This is now done in #476948, but if I understand correctly, we still need to add graphicsmagick-imagemagick-compat as dependency to the package. I don't have the guilty PDF file so it's hard for me to test.
