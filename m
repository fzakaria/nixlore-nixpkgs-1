From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor texinfo and update 7.0.3 -> 7.1
Date: Wed, 17 Jul 2024 11:56:56 +0000
Message-ID: <289690.c2233139809@nixpkgs.nixlore.dev>
In-Reply-To: <289690@nixpkgs.nixlore.dev>
References: <289690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289690#issuecomment-2233139809
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick update for folks following the conversation here:
[My investigation into the matter](https://github.com/NixOS/nixpkgs/pull/326249#issuecomment-2233007399) shows that the update from texinfo 7.0 to 7.1 broke the `ffmpeg_4` build and the fix proposed in #326249 addresses the issue.

Feel free to comment, test, double-check the changes proposed in #326249 🙂
The more eyes we get on this the surer we can be that a default texinfo of version 7.1 in nixpkgs will be stable by the time of the next release.
