From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: code-cursor: app fails to launch when clicking the icon
Date: Wed, 02 Apr 2025 18:08:52 +0000
Message-ID: <395542.c2773338183@nixpkgs.nixlore.dev>
In-Reply-To: <395542@nixpkgs.nixlore.dev>
References: <395542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395542#issuecomment-2773338183
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed, I can see the place in the derivation where I set up the .desktop. Filing a PR now.
