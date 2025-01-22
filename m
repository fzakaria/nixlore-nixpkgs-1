From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: out-of-tree modules failing to build on Linux 6.13
Date: Wed, 22 Jan 2025 13:39:12 +0000
Message-ID: <375605.c2607276921@nixpkgs.nixlore.dev>
In-Reply-To: <375605@nixpkgs.nixlore.dev>
References: <375605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375605#issuecomment-2607276921
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SigmaSquadron I'm strange to see that set buildRoot will fix the problem. I'm not sure why it was used. But now it is empty. I fix it by `export buildRoot=.`
