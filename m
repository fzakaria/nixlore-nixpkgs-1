From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sh hx` fails
Date: Mon, 15 Apr 2024 11:32:30 +0000
Message-ID: <304186.c2056608925@nixpkgs.nixlore.dev>
In-Reply-To: <304186@nixpkgs.nixlore.dev>
References: <304186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304186#issuecomment-2056608925
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`kitty bash -c hx` - executes hx as a command, not as a shell script. Binary files can be executed only "as a command".

Programs like google-chrome, discord, however utilise a "wrapper" .sh script to launch the actual binary. So you can execute them like `bash google-chrome-stable`.
