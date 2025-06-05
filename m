From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode.fhs: Transparent window
Date: Thu, 05 Jun 2025 09:06:27 +0000
Message-ID: <414012.c2943358481@nixpkgs.nixlore.dev>
In-Reply-To: <414012@nixpkgs.nixlore.dev>
References: <414012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414012#issuecomment-2943358481
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All I can say is somewhere in your config there is that environment variable. You have to remove that line, or you can set it explicitly equal to 0.
