From: "Ag1O1" <Ag1O1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama: "http://127.0.0.1:43799/completion": EOF
Date: Tue, 01 Jul 2025 06:39:09 +0000
Message-ID: <420687.c3022077943@nixpkgs.nixlore.dev>
In-Reply-To: <420687@nixpkgs.nixlore.dev>
References: <420687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420687#issuecomment-3022077943
X-GitHub-Login: Ag1O1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have the same issue, seems its a problem with cuda, for me at least. running ollama on cpu (disabling acceleration) works fine and the issue only arises when using acceleration
