From: "filips123" <filips123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefoxpwa : Failed to create icon directory
Date: Sat, 27 Apr 2024 16:24:49 +0000
Message-ID: <301194.c2081018608@nixpkgs.nixlore.dev>
In-Reply-To: <301194@nixpkgs.nixlore.dev>
References: <301194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301194#issuecomment-2081018608
X-GitHub-Login: filips123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I'm not sure how this error happens. The code already tries to create the icons directory and its parent directories (with `create_dir_all`) [here](https://github.com/search?q=repo%3Afilips123%2FPWAsForFirefox+path%3Anative%2Fsrc%2Fintegrations%2Fimplementation%2Flinux.rs+%22create_dir_all%28directory%29.context%28CREATE_ICON_DIRECTORY_ERROR%29%3F%3B%22&type=code). Maybe the problem is the lack of permissions to create a directory?
