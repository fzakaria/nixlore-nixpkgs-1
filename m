From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencord: 1.7.4 -> 1.7.8
Date: Sat, 20 Apr 2024 12:48:03 +0000
Message-ID: <305032.c2067663442@nixpkgs.nixlore.dev>
In-Reply-To: <305032@nixpkgs.nixlore.dev>
References: <305032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305032#issuecomment-2067663442
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see a reason for not backporting. It's parent Discord is almost always backported to latest stable release.

However this particular PR can't be automatically backported by the bot. One needs to manually cherry pick all the previous commits, including the file rename commit. Feel free to pick the job.
