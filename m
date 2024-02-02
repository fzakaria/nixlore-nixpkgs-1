From: "polygon" <polygon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpt4all-chat: init at 2.6.2
Date: Fri, 02 Feb 2024 12:52:21 +0000
Message-ID: <285719.c1923744635@nixpkgs.nixlore.dev>
In-Reply-To: <285719@nixpkgs.nixlore.dev>
References: <285719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285719#issuecomment-1923744635
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sadly, removing the `lib` folder broke the app.

Not the whole folder, just the files ending in `.a` inside the folder. Just gave it a go and seems to work without issues.
