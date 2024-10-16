From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/murmur: support setting custom stateDir, user and group
Date: Wed, 16 Oct 2024 01:04:26 +0000
Message-ID: <348534.r2370950103@nixpkgs.nixlore.dev>
In-Reply-To: <348534@nixpkgs.nixlore.dev>
References: <348534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348534#pullrequestreview-2370950103
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
<policy user="murmur">
            <allow own="net.sourceforge.mumble.murmur"/>
</policy>
```
Policy user needs to be changed as well.
