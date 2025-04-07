From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: canon-cups-ufr2: Regression in packaging (driver does not function)
Date: Mon, 07 Apr 2025 16:50:40 +0000
Message-ID: <396654.c2783990976@nixpkgs.nixlore.dev>
In-Reply-To: <396654@nixpkgs.nixlore.dev>
References: <396654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396654#issuecomment-2783990976
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5e2e98f3b71f1b7e0168e5c071bc9dff029287cb removed the lib64 symlink in gcc, which canon-cups-ufr2 is using for some reason. We'll have to change that to lib. Feel free to open a PR, otherwise I'll do it sometime this week.
