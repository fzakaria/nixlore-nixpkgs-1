From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rimsort: init at 1.0.6.2-hf-unstable-2024-04-26
Date: Mon, 22 Apr 2024 01:29:11 +0000
Message-ID: <304943.c2068323618@nixpkgs.nixlore.dev>
In-Reply-To: <304943@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943#issuecomment-2068323618
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ![image](https://private-user-images.githubusercontent.com/97130632/324182645-048123f6-790c-4884-a439-4f46cc5c08b3.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3MTM3MjI1ODksIm5iZiI6MTcxMzcyMjI4OSwicGF0aCI6Ii85NzEzMDYzMi8zMjQxODI2NDUtMDQ4MTIzZjYtNzkwYy00ODg0LWE0MzktNGY0NmNjNWMwOGIzLnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNDA0MjElMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjQwNDIxVDE3NTgwOVomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPWZmZDljNzk4ODliNTQ2ZmIzYzg3YzhkZWVjODRkMDE1NThlMTdlYjI3MjRiMmUyYjIyMjZmOWNhNDdkNmIwZGYmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0JmFjdG9yX2lkPTAma2V5X2lkPTAmcmVwb19pZD0wIn0.lmQ80vl_0wtUTC6qKq-1rGjm5qHMlMzzICuTU0tvATk) Rimsort doesn't detect git on NixOS.
> 
> ok this part is fixed in my latest commit. didn't notice python deps changed, I was still using `pygit2` instead of `gitpython`

So what's left in making it work (Making steamcmd and steam workshop work I assume), maybe making Rimsort a module is best? Also, you should probably include steamcmd as a dependecy
