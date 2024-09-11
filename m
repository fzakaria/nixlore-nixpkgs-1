From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edgedb: 5.2.3 -> 5.3.0
Date: Wed, 11 Sep 2024 22:25:11 +0000
Message-ID: <341201.c2344811484@nixpkgs.nixlore.dev>
In-Reply-To: <341201@nixpkgs.nixlore.dev>
References: <341201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341201#issuecomment-2344811484
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NotAShelf nixpkgs is a huge project, and it's hard for everyone to be across everything, but we try to do our best !

you can try something like this to see how other contributors add metadata to commit message 

```
git log -n 1000 | grep -i -e "diff" -e "changelog" -e "release" 
```
