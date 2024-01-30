From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2023/12/02 major updates (python312Packages, pythonRuntimeDepsCheckHook)
Date: Tue, 30 Jan 2024 11:38:05 +0000
Message-ID: <271586.c1916656484@nixpkgs.nixlore.dev>
In-Reply-To: <271586@nixpkgs.nixlore.dev>
References: <271586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271586#issuecomment-1916656484
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xformers upgrade is broken here:
https://github.com/NixOS/nixpkgs/pull/271586/commits/5dde5f31da583f36e7f79d0b9177b9faa8662f0a

Version 0.03 exists, but this is a typo in upstream repository:
![image](https://github.com/NixOS/nixpkgs/assets/6235312/a49b7d5a-d861-47a6-ac52-f71f19f72d4a)

And in fact, xformers version is downgraded here
0.0.22.post7 => 0.03

Version 0.0.22.post7 is much newer:
![image](https://github.com/NixOS/nixpkgs/assets/6235312/482004c4-5951-41de-8b16-fa567718f3ce)
