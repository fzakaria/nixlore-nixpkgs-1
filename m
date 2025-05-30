From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_apx-gui:_Failed_to_execute_child_process_=E2=80=9Capx?= =?utf-8?q?=E2=80=9D:_Failed_to_execve:_No_such_file_or_directory_(1)?=
Date: Fri, 30 May 2025 11:02:45 +0000
Message-ID: <412294.c2922042623@nixpkgs.nixlore.dev>
In-Reply-To: <412294@nixpkgs.nixlore.dev>
References: <412294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412294#issuecomment-2922042623
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, it appears if you try and create a Stack and give it a `Name`, but don't enter anything for the `Base`-field, then you get the above error. Ideally this shouldn't happen and the program should alert you to enter a value for `Base`, but this would be an upstream issue. If you enter a value for `Base` then everything works as expected.
