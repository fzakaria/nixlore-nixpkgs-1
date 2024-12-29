From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actions/no-channel-pr: re run when base branch is updated
Date: Sun, 29 Dec 2024 18:00:35 +0000
Message-ID: <369179.c2564799882@nixpkgs.nixlore.dev>
In-Reply-To: <369179@nixpkgs.nixlore.dev>
References: <369179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369179#issuecomment-2564799882
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, on edited action it will restart the workflow on an entirely new set of variables, which is not the same as restarting a failed job.
