From: "0xfell" <0xfell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking bug for code-cursor 0.45.14 -> current
Date: Fri, 28 Mar 2025 05:45:41 +0000
Message-ID: <392555.c2760250488@nixpkgs.nixlore.dev>
In-Reply-To: <392555@nixpkgs.nixlore.dev>
References: <392555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392555#issuecomment-2760250488
X-GitHub-Login: 0xfell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @sarahec

I tried the PR for code-cursor 0.47.8 and I was having some problems.
https://github.com/NixOS/nixpkgs/pull/393609

The app does not launch as it usually did from rofi (menu launcher) and when I launch it from terminal it shows this warning:

![Image](https://github.com/user-attachments/assets/eeee38cb-d022-42f0-b6e2-f1e0d50c7d40)

Beside that, everything else works fine and it can be used while terminal is running it.
