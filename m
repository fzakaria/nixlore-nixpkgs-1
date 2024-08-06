From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphics glitches in electron apps
Date: Tue, 06 Aug 2024 00:00:47 +0000
Message-ID: <332512.c2270120539@nixpkgs.nixlore.dev>
In-Reply-To: <332512@nixpkgs.nixlore.dev>
References: <332512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332512#issuecomment-2270120539
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the same thing on my desktop, but not my laptop. I think it's GPU related (I have an RX 7900 XTX on my desktop):

![image](https://github.com/user-attachments/assets/accf59c1-52ca-42a0-a117-d8ce9b9d932a)

I tried looking into this more before, but couldn't really narrow down what the issue was so I just pinned everything to an older version: https://github.com/kira-bruneau/nixos-config/commit/e1168bc05a3494f7196fcbe62acea291e1102b00
