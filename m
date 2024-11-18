From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodePackages_latest.nodejs
Date: Mon, 18 Nov 2024 12:26:16 +0000
Message-ID: <355919.c2482899018@nixpkgs.nixlore.dev>
In-Reply-To: <355919@nixpkgs.nixlore.dev>
References: <355919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355919#issuecomment-2482899018
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://github.com/user-attachments/assets/6492aa2f-49cb-4543-9b8a-4fcf226014e0)

Same thing with `v23.1.0`

```log
❯  nice
renice --priority 19 $$
nice
16
30272 (process ID) old priority 16, new priority 19
19
```
