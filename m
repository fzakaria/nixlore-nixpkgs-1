From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: failed to restart sysinit-reactivation.target
Date: Fri, 28 Feb 2025 19:00:55 +0000
Message-ID: <378535.c2691350911@nixpkgs.nixlore.dev>
In-Reply-To: <378535@nixpkgs.nixlore.dev>
References: <378535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378535#issuecomment-2691350911
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into the same issue every once in a while on our servers:

```
Failed to start remote-fs.target: Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
```

sometimes it's `multi-user.target` sometimes `remote-fs.target` sometimes something else
