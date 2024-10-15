From: "rasanderson" <rasanderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microsoft Edge Sidebar and copilot doesn't work
Date: Tue, 15 Oct 2024 13:59:10 +0000
Message-ID: <345125.c2414003031@nixpkgs.nixlore.dev>
In-Reply-To: <345125@nixpkgs.nixlore.dev>
References: <345125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345125#issuecomment-2414003031
X-GitHub-Login: rasanderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is the Office 365 Business version; I can use the Personal version of CoPilot, but the one integrated into Microsoft 365 Business fails with the message "To use Copilot, please go to Microsoft 365 app" with links to iPhone or PlayStore downloads. Everything else in Office 365 Business functions normally. The problem persists with Firefox and Chrome.
The only solution I've found is to run Microsoft Edge inside a WINE container (I'm using CrossOver) - CoPilot then functions normally.
