From: "freshprince" <freshprince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: Expose dev output
Date: Fri, 28 Feb 2025 20:12:08 +0000
Message-ID: <385850.c2691467670@nixpkgs.nixlore.dev>
In-Reply-To: <385850@nixpkgs.nixlore.dev>
References: <385850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385850#issuecomment-2691467670
X-GitHub-Login: freshprince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh. Wow! I didn't even notice that I could just depend on out to get to the header file. Thanks for the hint!

Here's a very small plugin that depends on weechat-unwrapped.dev: [send-weechat.tar.gz](https://github.com/user-attachments/files/19032681/send-weechat.tar.gz)

I guess I could also just depend on weechat-unwrapped without this PR.
