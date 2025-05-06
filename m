From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: 2.38.0 -> 2.39.0
Date: Tue, 06 May 2025 06:41:16 +0000
Message-ID: <402472.c2853440642@nixpkgs.nixlore.dev>
In-Reply-To: <402472@nixpkgs.nixlore.dev>
References: <402472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402472#issuecomment-2853440642
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compilation working != program working
Who here has a darwin and can test this program to see why it fails to find the version because I think it doesn't work even tho it compiles; I'm guessing paveloom since you clearly don't have darwin.

The below program builds completely fine, but it doesn't work
```
#include <stdio.h>

int main() {
    int *ptr = NULL;
    *ptr = 1;
    printf("",*ptr);
    return 0;
}
```
