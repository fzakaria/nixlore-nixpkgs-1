From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: disable memlocking when building with PAM support
Date: Tue, 10 Jun 2025 15:23:36 +0000
Message-ID: <411653.c2959700536@nixpkgs.nixlore.dev>
In-Reply-To: <411653@nixpkgs.nixlore.dev>
References: <411653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411653#issuecomment-2959700536
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, that sounds sensible. I actually moved my setup to socket activation to easily have [MPTCP support](https://www.mptcp.dev/faq.html#how-to-enable-mptcp-support-with-openssh), which might mean that I don't have sshd at all (I'm not that deep into sshd internals).
