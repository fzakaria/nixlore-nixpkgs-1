From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hardinfo2: fix meta.mainProgram
Date: Sun, 29 Dec 2024 12:49:07 +0000
Message-ID: <369075.c2564714756@nixpkgs.nixlore.dev>
In-Reply-To: <369075@nixpkgs.nixlore.dev>
References: <369075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369075#issuecomment-2564714756
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops sorry, it's my fault :sweat_smile:

Although it would be nice to have a check within nixpkgs to catch scenarios when `mainProgram` result in a non-existing path when using `lib.getExe` :o
